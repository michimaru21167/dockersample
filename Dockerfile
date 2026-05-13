# Dockerイメージの取得
FROM michimaru21167/centos-base:0.1

# 作成者の情報
LABEL maintainer="michimaru21167"

# Apache HTTP Serverのインストール
RUN yum -y install httpd

# Webコンテンツの配置
ADD html/ /var/www/html/

# ポートの解放
EXPOSE 80

# httpdの実行
CMD ["/usr/sbin/httpd","-D", "FOREGROUND"]