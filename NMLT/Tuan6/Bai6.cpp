#include <stdio.h>
#include <math.h>
int main()
{
	int n,i; float s = 0;
	printf("Nhap so nguyen N > 0: ");
	scanf("%d",&n);
	while (n <= 0)
	{
		printf("Yeu cau nhap lai: ");
		scanf("%d",&n);
	}
	for (i = 1; i <= n; i++)

		s += (float) pow(-1,i - 1) / pow(2*i,2);

	printf("Ket qua: %f",s);
}

