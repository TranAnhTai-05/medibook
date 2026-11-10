import sql from 'mssql';
import dotenv from 'dotenv';

dotenv.config();

// SQL Server Configuration from Environment Variables
const sqlConfig: sql.config = {
  server: process.env.MSSQL_SERVER || 'localhost',
  port: parseInt(process.env.MSSQL_PORT || '1433', 10),
  database: process.env.MSSQL_DATABASE || 'MediBookDb',
  user: process.env.MSSQL_USER || 'sa',
  password: process.env.MSSQL_PASSWORD || '',
  options: {
    encrypt: process.env.MSSQL_ENCRYPT === 'true',
    trustServerCertificate: process.env.MSSQL_TRUST_SERVER_CERTIFICATE !== 'false',
    enableArithAbort: true
  },
  pool: {
    max: 10,
    min: 0,
    idleTimeoutMillis: 30000
  }
};

let pool: sql.ConnectionPool | null = null;
let isConnected = false;

// Get or initialize SQL connection pool
export async function getSqlPool(): Promise<sql.ConnectionPool | null> {
  if (pool && isConnected) {
    return pool;
  }

  // If no password or server specified in env, consider SQL server not configured yet
  if (!process.env.MSSQL_SERVER && !process.env.MSSQL_PASSWORD) {
    return null;
  }

  try {
    pool = await new sql.ConnectionPool(sqlConfig).connect();
    isConnected = true;
    console.log(`[MSSQL] Successfully connected to MS SQL Server at ${sqlConfig.server}:${sqlConfig.port}/${sqlConfig.database}`);
    return pool;
  } catch (error) {
    isConnected = false;
    console.warn('[MSSQL] Connection warning:', (error as any)?.message || error);
    return null;
  }
}

// Check database connection status
export async function testSqlConnection(): Promise<{
  connected: boolean;
  server?: string;
  database?: string;
  error?: string;
}> {
  try {
    const p = await getSqlPool();
    if (!p) {
      return {
        connected: false,
        error: 'Chưa cấu hình thông tin kết nối MSSQL trong file .env (cần MSSQL_SERVER, MSSQL_USER, MSSQL_PASSWORD).'
      };
    }
    const result = await p.request().query('SELECT @@VERSION as version, DB_NAME() as dbName, GETUTCDATE() as utcDate');
    return {
      connected: true,
      server: String(sqlConfig.server),
      database: String(sqlConfig.database)
    };
  } catch (e: any) {
    return {
      connected: false,
      error: e?.message || 'Không thể kết nối tới máy chủ Microsoft SQL Server.'
    };
  }
}

// Execute query helper
export async function querySql<T = any>(queryString: string, params?: Record<string, any>): Promise<T[]> {
  const p = await getSqlPool();
  if (!p) {
    throw new Error('MSSQL connection is not available');
  }

  const req = p.request();
  if (params) {
    for (const [key, val] of Object.entries(params)) {
      req.input(key, val);
    }
  }

  const result = await req.query(queryString);
  return result.recordset as T[];
}

export { sql };
