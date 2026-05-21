# Dockerfile for Roshambo
FROM tomcat:9.0
LABEL maintainer="yourname@neumont.edu"
ADD target/roshambo.war /usr/local/tomcat/webapps
ADD target/roshambo/game.html /usr/local/tomcat/webapps/roshambo/index.html
EXPOSE 8080
CMD ["catalina.sh", "run"]
#FROM tomcat:10.0
#LABEL maintainer="kmarshall@neumont.edu"
#ADD target/roshambo.war /usr/local/tomcat/webapps/
#ADD target/roshambo/game.html /usr/local/tomcat/webapps/roshambo/index.html
#EXPOSE 8080
#CMD ["catalina.sh", "run"]
