#include <stdio.h>
int main()
{
	int a,b;
	printf("Nhap vao so nguyen a: ");
	scanf("%d",&a);
	printf("Nhap vao so nguyen b: ");
	scanf("%d",&b);
	if (a%b == 0)
		printf("b la uoc so cua a");
	else printf("b khong phai la uoc so cua a");
}
