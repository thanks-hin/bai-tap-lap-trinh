#include <stdio.h>
#include <math.h>
int main()
{
	int n,i; float s = 0;
	printf("Nhap so nguyen N >= 0: ");
	scanf("%d",&n);
	while (n < 0)
	{
		printf("Yeu cau nhap lai: ");
		scanf("%d",&n);
	}
	
	for (i = 0; i <= n; i++)
	{
		s += (float) pow(-1,i) / pow(2*i + 1,2);
		//printf("%f  ",s);
	}

	printf("Ket qua: %f",s);

}


