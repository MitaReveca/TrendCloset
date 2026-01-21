require('dotenv').config();

const transporter = nodemailer.createTransport({
  service: 'Gmail',
  auth: {
    user: process.env.EMAIL,
    pass: process.env.PASSWORD,
  },
});

const express = require('express');
const nodemailer = require('nodemailer');
const bodyParser = require('body-parser');

const app = express();
app.use(bodyParser.json()); // Для обработки JSON-запросов

// Настройка Nodemailer
const transporter = nodemailer.createTransport({
  service: 'Gmail', // Вы можете использовать другой сервис, например, Outlook, Yahoo
  auth: {
    user: 'your-email@gmail.com', // Ваш email
    pass: 'your-email-password', // Пароль или специальный App Password для Gmail
  },
});

// API для отправки кода подтверждения
app.post('/send-email', (req, res) => {
  const { email } = req.body;

  // Генерация 6-значного кода
  const verificationCode = Math.floor(100000 + Math.random() * 900000);

  const mailOptions = {
    from: 'your-email@gmail.com', // Отправитель
    to: email, // Кому отправляем
    subject: 'Your Verification Code',
    text: `Your verification code is: ${verificationCode}`, // Текст письма
  };

  transporter.sendMail(mailOptions, (error, info) => {
    if (error) {
      console.log('Error:', error);
      res.status(500).send({ message: 'Failed to send email' });
    } else {
      console.log('Email sent:', info.response);
      res.status(200).send({ message: 'Email sent successfully', code: verificationCode });
    }
  });
});

// Запуск сервера
const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
