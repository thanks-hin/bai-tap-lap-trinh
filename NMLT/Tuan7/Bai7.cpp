#include <stdio.h>
#include <math.h>
int toado(int x, int y, int r)
{
	float d = sqrt(x*x + y*y);
	if (d < r) return 1;
	else if (d == r) return 0;
	else if (d > r) return -1;
}

int main()
{
	int x,y,r,m;
	printf("Nhap x,y: ");
	scanf("%d %d",&x,&y);
	do {
		printf("Nhap r: ");
		scanf("%d",&r);
	}
	while (r <= 0);
	m = toado(x,y,r);
	if (m == 1)
	printf("Toa do nam trong duong tron");
	else if (m == 0)
	printf("Toa do nam tren duong tron");
	else if (m == -1)
	printf("Toa do nam ngoai duong tron");
}
