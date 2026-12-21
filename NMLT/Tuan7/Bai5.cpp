#include <stdio.h>
#include <math.h>
int nguyento(int n);

int main(){
	int i, n;
	printf("Nhap n: ");
	scanf("%d",&n);
	while (n < 2)
	{
		printf("Nhap lai: ");
		scanf("%d",&n);
	}
	printf("Cac so nguyen to: ");
	for (i = 2; i <= n; i++)
	{
		if (nguyento(i))
		{
			printf("%d",i);
			if (i != n)
			printf(" ");
		}
			
	}
}

int nguyento(int n)
{
	int i;
	for (i = 2; i <= sqrt(n); i++)
		if (n % i == 0)
			return 0;
	return 1;
}
