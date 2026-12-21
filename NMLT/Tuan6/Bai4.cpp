#include <stdio.h>
#include <math.h>
main()
{
	int i,n;
	float s1=0,s2=0,s3=1,s4=0;
	printf("Nhap N: ");
	scanf("%d",&n);
	while (n == 0)
		{
		printf("Vui long nhap lai: ");
		scanf("%d",&n);
		}
	for (i = 1; i <= n; i++)
	{
		s1 += i/n;
		s2 += pow(i,2);
		s3 *= (float)(2*i - 1)/(2*i);
		s4 += i*(i + 1)*(i + 2);
	}
	
	printf("S1 = %f\n",s1);
	printf("S2 = %f\n",sqrt(s2));
	printf("S3 = %f\n",s3);
	printf("S4 = %f\n",s4);
}
