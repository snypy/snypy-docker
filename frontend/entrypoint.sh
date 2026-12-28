API_ORIGIN=$(echo "$REST_API_URL" | sed -E 's,^(https?://[^/]+).*,\1,')
sed -i -e 's,API_ORIGIN,'"$API_ORIGIN"',g' /etc/nginx/conf.d/default.conf
find '/usr/share/nginx/html' -name '*.js' -exec sed -i -e 's,REST_API_URL,'"$REST_API_URL"',g' {} \;
nginx -g "daemon off;"