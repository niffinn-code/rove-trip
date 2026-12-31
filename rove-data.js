import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
export const supabase = createClient('https://akckgsgbkpvmfjyomsla.supabase.co','sb_publishable_WKxekIEbBz9TtHYwPjt4dw_1cDL1fYZ');
export async function loadPlaces(tripId){const {data,error}=await supabase.from('places').select('*').eq('trip_id',tripId).order('day').order('created_at');if(error)throw error;return data||[]}
export async function createPlace(place){const {data,error}=await supabase.from('places').insert(place).select().single();if(error)throw error;return data}
export async function updatePlace(id,patch){const {data,error}=await supabase.from('places').update(patch).eq('id',id).select().single();if(error)throw error;return data}
export async function deletePlace(id){const {error}=await supabase.from('places').delete().eq('id',id);if(error)throw error}
export async function uploadAlbumPhoto(file,tripId,caption,userId){const path=`${tripId}/${crypto.randomUUID()}-${file.name}`;const up=await supabase.storage.from('trip-photos').upload(path,file,{upsert:false});if(up.error)throw up.error;const {data:publicData}=supabase.storage.from('trip-photos').getPublicUrl(path);const row=await supabase.from('album_photos').insert({trip_id:tripId,storage_path:path,caption,uploaded_by:userId}).select().single();if(row.error)throw row.error;return {...row.data,url:publicData.publicUrl}}
