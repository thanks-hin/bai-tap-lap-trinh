#include <stdio.h>
int validDate(int d, int m, int y);
int main()
{
	int d,m,y;
	printf("Nhap vao ngay, thang, nam: ");
	scanf("%d %d %d",&d,&m,&y);
	if (validDate(d,m,y))
		printf("Ngay thang nam hop le");
	else printf("Ngay thang nam khong hop le");
}

int validDate(int d, int m, int y)
{
	int maxd = 31;
	if (d < 1 || d > 31 || m < 1 || m > 12) return 0;
	switch (m)
	{
		case 4: case 6: case 9: case 11: maxd = 30; break;
		case 2:{
			if (y % 400 ==0 || ( y%4==0 && y%100!=0))
			maxd = 28;
			break;
			}
	}
	return (d < maxd);
}

