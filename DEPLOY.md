# Rove 发布步骤

## Vercel

1. 将当前目录推送到 GitHub。
2. 在 Vercel Import Project 中选择仓库。
3. Build Command：`npm run build`
4. Output Directory：`dist`
5. 添加环境变量：
   - `VITE_SUPABASE_URL=https://akckgsgbkpvmfjyomsla.supabase.co`
   - `VITE_SUPABASE_ANON_KEY=sb_publishable_WKxekIEbBz9TtHYwPjt4dw_1cDL1fYZ`
6. Deploy。

部署后会得到可分享网址，例如 `https://rove-trip.vercel.app`。
