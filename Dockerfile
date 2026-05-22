# Dockerfile for Roshambo
FROM tomcat:10.0

LABEL maintainer="yourname@neumont.edu"

# Optional: clear default apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR into ROOT so app is at "/"
ADD target/roshambo.war /usr/local/tomcat/webapps/ROOT.war

# If your lab expects the HTML as a landing page, keep this:
ADD target/roshambo/game.html /usr/local/tomcat/webapps/roshambo/index.html

EXPOSE 8080

CMD ["catalina.sh", "run"]
