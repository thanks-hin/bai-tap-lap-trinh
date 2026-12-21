#include <stdio.h>

int main()
{
	int giavon,giaban,lo,lai; float phantram,a;
	lo = 0; lai = 0;
	printf("Nhap gia von (dong): ");
	scanf("%d",&giavon);
	printf("Nhap gia ban (dong): ");
	scanf("%d",&giaban);
	if (giavon > giaban)
	{
		lo = giavon - giaban;
		phantram = (lo*100)/giavon;
		printf("Lo %.2f%%.",phantram);
	}
	else if (giavon < giaban)
	{
		lai = giaban - giavon;
		phantram = (lai*100)/giavon;
		printf("Lai %.2f%%.",phantram);
	}
	else printf("Khong lo cung khong lai.");
}

