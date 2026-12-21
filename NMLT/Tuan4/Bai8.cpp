#include <stdio.h>
int main()
{
	int n,s=0;
	s = 0;
	do
	{
		printf("Nhap so nguyen: ");
		scanf("%d",&n);
		if (n != 0)
			s = s + n;
	}
	while (n != 0);
	printf("Tong cac so nguyen da nhap la: %d",s);
}

