
set -euo pipefail

echo "STARTING DEMO SCRIPT..."
echo "CLONING KAYOBE REPO..."
echo "KAYOBE REPO CLONED"
cd ~/kayobe
echo "KAYOBE DEV ENVIRONMENT INSTALLED"


# Environment setup

echo "SETTING UP ENVIRONMENT..."
source ~/kayobe-venv/bin/activate

cd ~/ansible-role-gns3

# Install GNS3
echo "RUNNING ANSIBLE PLAYBOOK TO INSTALL GNS3..."
echo "GNS3 INSTALLED!"


groups_file=~/kayobe/config/src/kayobe-config/etc/kayobe/inventory/groups
host="switch1"
if ! awk '/^\[mgmt-switches\]/{flag=1;next}/^\[/{flag=0} flag && $0 == "'"$host"'"' "$groups_file" | grep -q "$host"; then
    sed -i "/^\[mgmt-switches\]$/a ${host}" "$groups_file"
fi
echo "SWITCH HOST_VARS COPIED"


cd ~/kayobe

source ~/kayobe/config/src/kayobe-config/kayobe-env
pip install -e ~/kayobe

kayobe control host bootstrap
kayobe physical network configure --group mgmt-switches
