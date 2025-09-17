import streamlit as st
import subprocess
import os

# Set working directory to your Terraform root module
TERRAFORM_DIR = os.path.abspath(".")

def run_terraform_command(command, auto_approve=False):
    """Run a terraform command in the Terraform directory and return the output."""
    full_command = ["terraform"] + command
    if auto_approve:
        full_command.append("-auto-approve")

    try:
        result = subprocess.run(
            full_command,
            cwd=TERRAFORM_DIR,
            check=True,
            capture_output=True,
            text=True
        )
        return result.stdout
    except subprocess.CalledProcessError as e:
        return e.stderr


st.title("🧱 Azure VM Provisioner with Terraform + Streamlit")

st.markdown("Use this app to launch or destroy a VM on Azure using Terraform modules.")

# Terraform variable inputs
st.subheader("🔧 Configuration")

resource_group = st.text_input("Resource Group Name", value="rahul-rg")
location = st.text_input("Location", value="eastus")
admin_username = st.text_input("Admin Username", value="azureuser")
vm_size = st.selectbox("VM Size", ["Standard_B1s", "Standard_DS1_v2", "Standard_D2s_v3"], index=0)
os_disk_type = st.selectbox("OS Disk Type", ["Standard_LRS", "Premium_LRS"], index=0)

# Button Actions
if st.button("📦 Init Terraform"):
    st.text("Initializing Terraform...")
    output = run_terraform_command(["init"])
    st.code(output)

if st.button("🚀 Apply (Provision VM)"):
    st.text("Provisioning Azure resources...")
    # Set environment variables or .tfvars dynamically if needed
    output = run_terraform_command(["apply"], auto_approve=True)
    st.code(output)

if st.button("💣 Destroy Infrastructure"):
    st.warning("Destroying all infrastructure defined in Terraform...")
    output = run_terraform_command(["destroy"], auto_approve=True)
    st.code(output)

if st.button("🔍 Terraform Show"):
    output = run_terraform_command(["show"])
    st.code(output)

st.markdown("---")
st.info("Terraform directory: `" + TERRAFORM_DIR + "`")

