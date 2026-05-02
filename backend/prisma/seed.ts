import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  // Clear existing users
  await prisma.user.deleteMany();

  const users = [
    {
      name: 'Rahul Sharma',
      email: 'rahul@demo.com',
      role: 'employee',
    },
    {
      name: 'Priya Mehta',
      email: 'priya@demo.com',
      role: 'employee',
    },
    {
      name: 'Amit Verma',
      email: 'amit@demo.com',
      role: 'manager',
    },
  ];

  for (const user of users) {
    const createdUser = await prisma.user.upsert({
      where: { email: user.email },
      update: {},
      create: user,
    });
    console.log(`Created user: ${createdUser.name} (${createdUser.role}) - ID: ${createdUser.id}`);
  }
}

main()
  .then(async () => {
    await prisma.$disconnect();
  })
  .catch(async (e) => {
    console.error(e);
    await prisma.$disconnect();
    process.exit(1);
  });
