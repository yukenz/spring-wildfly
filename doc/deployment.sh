export WFLY_HOME=/app/wildfly-37.0.1.Final
export JAVA_OPTS="-Dcom.sun.management.jmxremote.port=6666 -Dcom.sun.management.jmxremote.ssl=false -Dcom.sun.management.jmxremote.authenticate=false"

# Notes
# Disable -secmgr for SpringBoot Deployment

# Standalone
./standalone.sh -b 0.0.0.0 --server-config=standalone.xml -secmgr --stability=experimental
vim /app/wildfly-37.0.1.Final/standalone/configuration/standalone.xml

# Domain
./domain.sh -b 0.0.0.0  --domain-config=domain.xml -secmgr --stability=experimental
vim /app/wildfly-37.0.1.Final/domain/configuration/domain.xml

# Listen Port
ssh -i .ssh\id_rsa -CN -L8080:127.0.0.1:8080 -L8443:127.0.0.1:8443 -L9990:127.0.0.1:9990 -L6666:127.0.0.1:6666 deploy@34.101.193.140

# Config Management
vim /app/wildfly-37.0.1.Final/standalone/configuration/mgmt-users.properties
vim /app/wildfly-37.0.1.Final/standalone/configuration/mgmt-groups.properties

vim /app/wildfly-37.0.1.Final/domain/configuration/mgmt-users.properties
vim /app/wildfly-37.0.1.Final/domain/configuration/mgmt-groups.properties