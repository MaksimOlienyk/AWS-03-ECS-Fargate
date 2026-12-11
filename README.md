# 3. ECR, ECS Fargate та Application Load Balancer

Перед запуском потрібні AWS CLI v2, Terraform та авторизований AWS-профіль. Виберіть профіль через `AWS_PROFILE`. Регіон за замовчуванням — `us-east-1`. Потрібен Docker. Fargate й ALB можуть тарифікуватися. [Ціни Fargate](https://aws.amazon.com/fargate/pricing/), [ціни Elastic Load Balancing](https://aws.amazon.com/elasticloadbalancing/pricing/).

## Завантаження образу й розгортання

```sh
terraform -chdir=registry init
terraform -chdir=registry apply
repository=$(terraform -chdir=registry output -raw repository_url)
region=$(terraform -chdir=registry output -raw region)
aws ecr get-login-password --region "$region" | docker login --username AWS --password-stdin "${repository%%/*}"
docker build --platform linux/amd64 -t "$repository:v1" .
docker push "$repository:v1"
terraform init
terraform apply
curl -fsS "$(terraform output -raw url)"
```

Для оновлення образу опублікуйте новий тег і передайте його через `-var=image_tag=...`. Якщо змінюєте регіон або назву ECR, використовуйте однакові значення в обох конфігураціях.

Відкрийте URL ALB у браузері. Зробіть знімок адресного рядка та JSON `{"status":"ok","service":"ecs-fargate"}`.

## Видалення ресурсів

Спершу виконайте `terraform destroy` у корені, потім `terraform -chdir=registry destroy`. Видалення навчального ECR також видаляє його образи.
