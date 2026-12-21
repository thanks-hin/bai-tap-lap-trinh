#include <stdio.h>
#include <math.h>
void tamGiac (int x1,int y1,int x2,int y2,int x3,int y3);

int main()
{
	//A(x1,y1) B(x2,y2) C(x3,y3)
	int x1,y1,x2,y2,x3,y3,kq;
	float a,b,c;
	printf("Nhap toa do x,y cua diem A: ");
	scanf("%d %d",&x1,&y1);
	printf("Nhap toa do x,y cua diem B: ");
	scanf("%d %d",&x2,&y2);
	printf("Nhap toa do x,y cua diem C: ");
	scanf("%d %d",&x3,&y3);
	tamGiac(x1,y1,x2,y2,x3,y3);
}

void tamGiac (int x1,int y1,int x2,int y2,int x3,int y3)
{
	float dt;
	dt = 0.5 * fabs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2));
	if (dt == 0)
	printf("3 diem khong tao thanh tam giac");
	else printf("Dien tich tam giac: %.2f",dt);
}

