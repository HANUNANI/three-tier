# Three-Tier Architecture Project

This project implements a three-tier architecture with separate folders for frontend, backend, database, and infrastructure (Terraform).

## Project Structure

- **frontend/** — UI code (from `web/` folder in the original repo)
- **backend/** — Backend microservices (cart, catalogue, dispatch, payment, ratings, shipping, user)
- **database/** — Database schemas and data (MongoDB and MySQL)
- **terraform/** — Infrastructure as code for AWS provisioning

## How to use

1. Navigate to the `terraform/` folder and run Terraform commands to provision infrastructure.
2. Deploy backend microservices from the `backend/` folder.
3. Serve the frontend application from the `frontend/` folder.
4. Set up your database schemas and data using scripts in the `database/` folder.

## Credits

Frontend code adapted from [Abhishek Veeramalla's repo](https://github.com/iam-veeramalla/three-tier-architecture-demo).

---

Feel free to customize and expand this README as needed.
