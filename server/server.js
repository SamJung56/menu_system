const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = 3000;

// 미들웨어 설정
app.use(cors()); // Flutter 웹/모바일 및 Electron에서의 접근 허용
app.use(express.json()); // JSON 요청 본문 파싱

// 정적 파일(public/index.html) 서빙 - 브라우저 클라이언트를 서버가 직접 제공
app.use(express.static(path.join(__dirname, 'public')));

// MySQL 연결 풀(Pool) 설정
// 실제 환경에 맞게 host, user, password, database를 수정하세요.
const pool = mysql.createPool({
  host: 'localhost',
  user: 'root',
  password: '!!Jsw!2156', // MySQL 비밀번호 입력
  database: 'seokgalbi_db',  // 생성한 데이터베이스 이름
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  allowPublicKeyRetrieval: true,
});

// 1. 예약 목록 조회 (GET) - 날짜별 필터링 지원
// 예: GET /api/reservations?date=2026-06-26
app.get('/api/reservations', async (req, res) => {
  try {
    const { date } = req.query;
    let query = 'SELECT * FROM reservations';
    const params = [];

    if (date) {
      query += ' WHERE DATE(date) = ?';
      params.push(date);
    }
    query += ' ORDER BY date DESC, time ASC';

    const [rows] = await pool.query(query, params);
    res.status(200).json(rows);
  } catch (error) {
    console.error('예약 조회 오류:', error);
    res.status(500).json({ error: '데이터베이스 조회 중 오류가 발생했습니다.' });
  }
});

// 2. 새로운 예약 등록 (POST) - 고객 모드 & 관리자 수동 등록 공용
app.post('/api/reservations', async (req, res) => {
  try {
    const { name, guests, time, date, notes, status } = req.body;

    if (!name || !guests || !time || !date) {
      return res.status(400).json({ error: '필수 예약 정보가 누락되었습니다.' });
    }

    // ISO 문자열에서 날짜(YYYY-MM-DD)만 추출
    const formattedDate = date.split('T')[0];

    const query = `
      INSERT INTO reservations (name, guests, time, date, notes, status)
      VALUES (?, ?, ?, ?, ?, ?)
    `;
    const [result] = await pool.query(query, [
      name,
      guests,
      time,
      formattedDate,
      notes || '',
      status || '대기중',
    ]);

    res.status(201).json({
      message: '예약이 성공적으로 등록되었습니다.',
      id: result.insertId,
    });
  } catch (error) {
    console.error('예약 등록 오류:', error);
    res.status(500).json({ error: '예약 저장 중 오류가 발생했습니다.' });
  }
});

// 3. 예약 상태 변경 (PATCH) - 관리자 승인/완료/취소 처리
app.patch('/api/reservations/:id/status', async (req, res) => {
  try {
    const { id } = req.params;
    const { status } = req.body;

    if (!status) {
      return res.status(400).json({ error: '변경할 상태값이 필요합니다.' });
    }

    const query = 'UPDATE reservations SET status = ? WHERE id = ?';
    const [result] = await pool.query(query, [status, id]);

    if (result.affectedRows === 0) {
      return res.status(404).json({ error: '해당 예약을 찾을 수 없습니다.' });
    }

    res.status(200).json({ message: '예약 상태가 업데이트되었습니다.' });
  } catch (error) {
    console.error('상태 변경 오류:', error);
    res.status(500).json({ error: '상태 변경 중 오류가 발생했습니다.' });
  }
});

// 4. 예약 삭제 (DELETE) - 필요 시 테스트 데이터 정리용
app.delete('/api/reservations/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const [result] = await pool.query('DELETE FROM reservations WHERE id = ?', [id]);

    if (result.affectedRows === 0) {
      return res.status(404).json({ error: '해당 예약을 찾을 수 없습니다.' });
    }

    res.status(200).json({ message: '예약이 삭제되었습니다.' });
  } catch (error) {
    console.error('예약 삭제 오류:', error);
    res.status(500).json({ error: '예약 삭제 중 오류가 발생했습니다.' });
  }
});

// 서버 실행 (127.0.0.1 및 0.0.0.0 모두 접근 가능하도록 listen)
app.listen(PORT, '0.0.0.0', () => {
  console.log(`🚀 예약 API & 웹 서버가 http://127.0.0.1:${PORT} 에서 실행 중입니다.`);
});