#include <stdio.h>

int ucln(int a, int b);
int bcnn(int a, int b);

int main()
{
	int a,b;
	do
	{
		printf("Nhap a va b: ");
		scanf("%d %d", &a, &b);
	}
	while (a <= 0 || b <= 0);
	printf("UCLN cua %d va %d: %d",a,b,ucln(a,b));
	printf("\nBCNN cua %d va %d: %d",a,b,bcnn(a,b));
}

int ucln(int a, int b)
{
	while (a != b)
		if (a > b)
		a -= b;
		else b -= a;
	return a;
}
int bcnn(int a, int b)
{
	float kq;
	kq = (a*b)/ucln(a,b);
	return kq;
}
