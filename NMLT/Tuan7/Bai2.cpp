#include <stdio.h>

int fibo(int N);

int main(){
	int n;
	do
	{
	printf("Nhap n: ");
	scanf("%d",&n);
	}
	while (n < 1);
	printf("So hang thu n cua day Fibonacci: %d",fibo(n));
}

int fibo(int N)
{
	int i, tg = 1, t1 = 1, t2 = 1;
	for (i = 3; i <= N; i++)
	{
		tg = t1 + t2;
		t1 = t2;
		t2 = tg;
	}
	return tg;
}
