#include <stdio.h>

void xuatnhiphan(int n);

int main()
{
	int n;
	printf("Nhap n: ");
	scanf("%d",&n);
	xuatnhiphan(n);
}

void xuatnhiphan(int n)
{
	if (n >= 0) {
		if (n/2 > 0)
			xuatnhiphan(n/2);
		printf("%d",n%2);
	}
}
