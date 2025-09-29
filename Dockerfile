# 1. เริ่มต้นจาก Image n8n เวอร์ชันล่าสุด
FROM n8nio/n8n:latest

# 2. สลับไปใช้สิทธิ์ root ชั่วคราวเพื่อติดตั้งโปรแกรม
USER root

# 3. รันคำสั่งเพื่อติดตั้ง pandoc (n8n image ใช้ Alpine Linux ซึ่งใช้คำสั่ง apk)
RUN apk add --no-cache pandoc

# 4. สลับกลับไปใช้ user 'node' ตามมาตรฐานความปลอดภัยของ n8n
USER node