# Azure VPN Automation with Terraform

This project provides an automated solution for managing Azure VPN connections using Terraform and GitHub Actions. The VPN is automatically created at 7:00 AM and destroyed at 7:00 PM on business days, resulting in significant cost savings.

## Overview

The automation creates and manages:
- Virtual Network Gateway
- VPN Connection to existing Local Network Gateway
- Automated scheduling for business hours

## Architecture

```
Azure Resources:
├── Virtual Network Gateway (VNG_s2s)
├── VPN Connection (CNC_ipsec_vivo)
└── Local Network Gateway (existing - LGN_Sophos_VIVO)

Automation:
├── GitHub Actions Workflow
├── Terraform Configuration
└── Scheduled Execution (7:00 AM / 7:00 PM BRT)
```

## Features

- **Automated Scheduling**: VPN automatically created at 7:00 AM and destroyed at 7:00 PM (Monday-Friday)
- **Manual Control**: Execute apply/destroy operations manually when needed
- **Cost Optimization**: VPN active only during business hours (~50% cost reduction)
- **Infrastructure as Code**: Complete Terraform configuration
- **CI/CD Integration**: GitHub Actions workflow for automation
- **Security**: Azure credentials stored as encrypted secrets

## Prerequisites

- Azure CLI installed and configured
- GitHub repository
- Azure subscription with appropriate permissions
- Existing Azure resources:
  - Public IP address
  - Gateway subnet
  - Local Network Gateway

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/vpn-azure.git
cd vpn-azure
```

### 2. Configure Azure Credentials

Create a Service Principal for GitHub Actions:

```bash
az ad sp create-for-rbac \
  --name "vpn-automation-github" \
  --role "Contributor" \
  --scopes "/subscriptions/YOUR_SUBSCRIPTION_ID" \
  --sdk-auth
```

### 3. Configure GitHub Secrets

1. Go to your GitHub repository
2. Navigate to Settings > Secrets and variables > Actions
3. Add a new repository secret:
   - Name: `AZURE_CREDENTIALS`
   - Value: The JSON output from step 2

### 4. Update Configuration

Edit `terraform.tfvars` with your specific values:

```hcl
subscription_id = "your-subscription-id"
client_id       = "your-client-id"
client_secret   = "your-client-secret"
tenant_id       = "your-tenant-id"

# Update these with your actual values
subnet_id       = "your-gateway-subnet-id"
public_ip_id    = "your-public-ip-id"
existing_local_network_gateway_id = "your-local-network-gateway-id"
shared_key      = "your-shared-key"
```

### 5. Deploy

Push the code to trigger the automation:

```bash
git add .
git commit -m "Initial VPN automation setup"
git push origin main
```

## Configuration

### Terraform Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `location` | Azure region | `brazilsouth` |
| `vpn_name` | Virtual Network Gateway name | `VNG_s2s` |
| `gateway_type` | Gateway type | `Vpn` |
| `sku` | Gateway SKU | `VpnGw1` |
| `vpn_type` | VPN type | `RouteBased` |
| `connection_name` | VPN connection name | `Example_Connection` |
| `connection_type` | Connection type | `IPsec` |

### GitHub Actions Schedule

The workflow is configured to run:
- **7:00 AM BRT** (10:00 UTC): Create VPN
- **7:00 PM BRT** (22:00 UTC): Destroy VPN
- **Business days only** (Monday-Friday)

## Usage

### Automatic Execution

The VPN will be automatically managed according to the schedule. No manual intervention required.

### Manual Execution

1. Go to GitHub Actions tab
2. Select "VPN Automation" workflow
3. Click "Run workflow"
4. Choose action:
   - `apply`: Create VPN
   - `destroy`: Destroy VPN
   - `plan`: Show planned changes

### Local Execution

```bash
# Initialize Terraform
terraform init

# Plan changes
terraform plan

# Apply changes
terraform apply

# Destroy resources
terraform destroy
```

## Monitoring

### GitHub Actions

- View execution logs in the Actions tab
- Email notifications for success/failure
- Detailed step-by-step logs

### Azure Portal

- Monitor resource status in Azure Portal
- Check VPN connection status
- Review resource costs

## Security

- Azure credentials stored as encrypted GitHub secrets
- Service Principal with minimal required permissions
- Terraform state file excluded from version control
- Sensitive variables marked appropriately

## Troubleshooting

### Common Issues

**Authentication Failed**
- Verify `AZURE_CREDENTIALS` secret is correctly configured
- Check Service Principal permissions
- Ensure subscription is active

**Terraform Init Failed**
- Verify provider configuration
- Check variable definitions
- Ensure all required variables are set

**Resource Already Exists**
- Run `terraform destroy` manually first
- Or import existing resources

### Logs

Check GitHub Actions logs for detailed error information:
1. Go to Actions tab
2. Click on failed workflow run
3. Expand individual steps for detailed logs

## Cost Optimization

This automation provides significant cost savings:
- VPN active only during business hours (12 hours/day)
- Inactive during nights and weekends
- Estimated 50% reduction in VPN costs

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Create an issue in the GitHub repository
- Check the troubleshooting section
- Review GitHub Actions logs

## Changelog

### v1.0.0
- Initial release
- Automated VPN creation/destruction
- GitHub Actions integration
- Terraform configuration
- Cost optimization features
