#include <stdio.h>
#include <math.h>

void ptb2(float a, float b, float c);
void nganhang(double tien, float lai, int nam);

int main()
{
	int luachon;
	printf("1 - Quadratic equation ax^2 + bx + c = 0\n");
	printf("2 - Bank deposit problem\n");
	printf("3 - Quit\n");
	do {
		printf("Choose an operation: ");
		scanf("%d",&luachon);
	}
	while (luachon < 1 || luachon > 3);
	
	switch (luachon)
	{
		case 1:{
			float a,b,c;
			printf("Nhap a,b,c: ");
			scanf("%f %f %f",&a,&b,&c);
			ptb2(a,b,c);
			break;
		}
		case 2:{
			double tiengui; float laisuat;
			int sonam;
			do{
				printf("Nhap tien gui (>0): ");
				scanf("%lf",&tiengui);
			}
			while (tiengui <= 0);
			do{
				printf("Nhap lai suat (<=1.0): ");
				scanf("%f",&laisuat);
			}
			while (laisuat <= 0 || laisuat > 1);
			do{
				printf("Nhap so nam gui (int>0): ");
				scanf("%d",&sonam);
			}
			while (sonam <= 0);
			nganhang(tiengui,laisuat,sonam);
			break;
			}
		case 3: return 0;
	}
}

void ptb2(float a, float b, float c)
{
	float delta, x1, x2;
	if (a == 0) {
    printf("Phuong trinh khong hop le, a = 0");
    return;
	}
	delta = b*b - 4*a*c;
	if (delta < 0)
		printf("PT vo nghiem");
	else if (delta == 0)
	{
		x1 = (-b) / (2*a);
		printf("PT co nghiem kep: x1 = x2 = %.4f",x1);
	}
	else {
		x1 = (-b + sqrt(delta)) / (2*a);
		x2 = (-b - sqrt(delta)) / (2*a);
		printf("PT co 2 nghiem rieng biet:\n");
		printf("x1 = %.4f \nx2 = %.4f",x1,x2);
	}	
}

void nganhang(double tien, float lai, int nam)
{
	double p;
	p = tien * pow(1 + lai, nam);
	printf("So tien co duoc: %.2lf",p);
}
