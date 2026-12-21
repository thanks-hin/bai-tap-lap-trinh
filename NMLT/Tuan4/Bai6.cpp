#include <stdio.h>
int main()
{
	int i,n,k=0;
	printf("Nhap 1 so: ");
	scanf("%d",&n);
	for (i = 1; i<=n; i++)
	{
			if ( n % i == 0 )
			k = k + 1;
	}
			if (k==2)
				printf("%d la so nguyen to.\n",n);
			else printf("%d khong phai so nguyen to.",n);
}
	

