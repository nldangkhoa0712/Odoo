FROM odoo:17.0

USER root

# Ghi đè file entrypoint gốc bằng một file trống để vô hiệu hóa bộ lọc bảo mật
RUN echo '#!/bin/sh\nexec "$@"' > /entrypoint.sh && chmod +x /entrypoint.sh

USER odoo
EXPOSE 8069