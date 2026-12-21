#include <stdio.h>
#define t1 120000
#define t2 90000
#define t3 85000
#define t4 70000
int main()
{
	int n,thanhtien;
	printf("Nhap vao so luong: ");
	scanf("%d",&n);
	if (n<=3)
	{
		thanhtien = n*t1;
	}
	else if (n>=4 && n<=6){
		thanhtien = (n-3)*t2 + 3*t1;}
	else if (n>=7 && n<=10){
		thanhtien = (n-6)*t3 + 3*t2 + 3*t1;}
	else if (n>=11){
		thanhtien = (n-10)*t4 + 3*t3 + 3*t2 + 3*t1;
	}
	printf("Thanh tien cua ban la: %d$.",thanhtien);
}

