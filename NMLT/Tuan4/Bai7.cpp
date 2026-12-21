#include <stdio.h>
int main()
{
	int a,b,tg,i,ucln;
	printf("Nhap vao 2 so nguyen duong: ");
	scanf("%d %d",&a,&b);
	if (a > b)
		{
		tg = a; a = b; b = tg; //hoan doi de gtln la b
		}
	for (i = a; i >= 1; i--)
		{
		if (a % i == 0 && b % i == 0)
			{
			ucln = i;
			break;
			}
		}
	printf("Uoc chung lon nhat: %d",ucln);
	
}

