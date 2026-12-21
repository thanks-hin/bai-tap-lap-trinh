#include <stdio.h>
int main()
{
	int a,sodu;
	printf("Nhap 1 so: ");
	scanf("%d",&a);
	sodu = a%2;
	(sodu==0)? printf("So %d la so chan.",a) : printf("So %d la so le.",a);
}

