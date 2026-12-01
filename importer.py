"""Import TMDB metadata only. Secrets must be supplied by the repository owner."""
import os, time, json, urllib.request, urllib.parse, urllib.error
from datetime import datetime, timezone
TOKEN=os.environ['TMDB_READ_TOKEN']; URL=os.environ['SUPABASE_URL'].rstrip('/'); KEY=os.environ['SUPABASE_SERVICE_ROLE_KEY']
LIMIT=min(10000,max(1,int(os.getenv('IMPORT_LIMIT','10000'))))
def request(url,headers,data=None):
    for attempt in range(6):
        try:
            with urllib.request.urlopen(urllib.request.Request(url,headers=headers,data=data),timeout=60) as r:
                return json.loads(r.read() or b'null')
        except urllib.error.HTTPError as e:
            if e.code not in (429,500,502,503,504) or attempt==5: raise RuntimeError(f'HTTP {e.code} from {urllib.parse.urlsplit(url).hostname}') from None
            time.sleep(min(60,2**attempt))
        except (TimeoutError,urllib.error.URLError):
            if attempt==5: raise
            time.sleep(2**attempt)
def sync():
    count=0; seen=set(); active={'movie','tv'}; batch=[]
    def flush():
        if not batch:return
        request(URL+'/rest/v1/tmdb_titles?on_conflict=media_type,tmdb_id',{'apikey':KEY,'Authorization':'Bearer '+KEY,'Content-Type':'application/json','Prefer':'resolution=merge-duplicates,return=minimal'},json.dumps(batch).encode());batch.clear()
    for page in range(1,501):
        for kind in ('movie','tv'):
            if kind not in active:continue
            params=urllib.parse.urlencode({'page':page,'include_adult':'false','sort_by':'popularity.desc','language':'en-US'})
            d=request('https://api.themoviedb.org/3/discover/'+kind+'?'+params,{'Authorization':'Bearer '+TOKEN,'Accept':'application/json'})
            for x in d.get('results',[]):
                ident=(kind,x['id'])
                if x.get('adult') or ident in seen:continue
                seen.add(ident); poster=x.get('poster_path')
                batch.append(dict(media_type=kind,tmdb_id=x['id'],title=x.get('title') or x.get('name') or 'Untitled',description=x.get('overview') or '',poster='https://image.tmdb.org/t/p/w500'+poster if poster else None,original_language=x.get('original_language'),release_date=x.get('release_date') or x.get('first_air_date') or '',popularity=x.get('popularity') or 0,updated_at=datetime.now(timezone.utc).isoformat()))
                count+=1
                if len(batch)>=100:flush()
                if count>=LIMIT:flush();print(f'Upserted {count} titles');return
            if page>=d.get('total_pages',0):active.discard(kind)
            time.sleep(.15)
        if not active:break
    flush();print(f'Upserted {count} titles')
if __name__=='__main__':sync()
