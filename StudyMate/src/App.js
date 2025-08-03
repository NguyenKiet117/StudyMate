import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import { Toaster } from 'react-hot-toast';
import { ThemeProvider } from 'styled-components';
import { Helmet } from 'react-helmet';

// Components
import SplashScreen from './components/SplashScreen';
import LoginScreen from './components/auth/LoginScreen';
import RegisterScreen from './components/auth/RegisterScreen';
import DashboardScreen from './components/dashboard/DashboardScreen';
import ScheduleScreen from './components/schedule/ScheduleScreen';
import TasksScreen from './components/tasks/TasksScreen';
import ResourcesScreen from './components/resources/ResourcesScreen';
import ProfileScreen from './components/profile/ProfileScreen';
import Navigation from './components/common/Navigation';

// Context
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { ThemeContext } from './contexts/ThemeContext';

// Styles
import { lightTheme, darkTheme } from './styles/theme';
import GlobalStyles from './styles/GlobalStyles';

// Mock data for demo
const mockUser = {
  id: '1',
  email: 'student@example.com',
  displayName: 'John Doe',
  photoUrl: null,
  university: 'Example University',
  major: 'Computer Science',
  yearLevel: 3
};

function AppContent() {
  const { user, loading } = useAuth();
  const [theme, setTheme] = useState('light');

  const toggleTheme = () => {
    setTheme(theme === 'light' ? 'dark' : 'light');
    document.documentElement.setAttribute('data-theme', theme === 'light' ? 'dark' : 'light');
  };

  useEffect(() => {
    // Set initial theme
    document.documentElement.setAttribute('data-theme', theme);
  }, [theme]);

  if (loading) {
    return <SplashScreen />;
  }

  return (
    <ThemeContext.Provider value={{ theme, toggleTheme }}>
      <ThemeProvider theme={theme === 'light' ? lightTheme : darkTheme}>
        <Helmet>
          <title>StudyMate - Academic Success Partner</title>
          <meta name="description" content="Manage your academic schedules, tasks, and learning resources efficiently with StudyMate." />
        </Helmet>
        
        <GlobalStyles />
        <Toaster 
          position="top-right"
          toastOptions={{
            duration: 4000,
            style: {
              background: theme === 'light' ? '#fff' : '#2d2d2d',
              color: theme === 'light' ? '#333' : '#fff',
            },
          }}
        />

        <Router>
          <div className="app">
            {user ? (
              <>
                <Navigation />
                <main className="main-content">
                  <Routes>
                    <Route path="/" element={<DashboardScreen />} />
                    <Route path="/schedule" element={<ScheduleScreen />} />
                    <Route path="/tasks" element={<TasksScreen />} />
                    <Route path="/resources" element={<ResourcesScreen />} />
                    <Route path="/profile" element={<ProfileScreen />} />
                    <Route path="*" element={<Navigate to="/" replace />} />
                  </Routes>
                </main>
              </>
            ) : (
              <Routes>
                <Route path="/login" element={<LoginScreen />} />
                <Route path="/register" element={<RegisterScreen />} />
                <Route path="*" element={<Navigate to="/login" replace />} />
              </Routes>
            )}
          </div>
        </Router>
      </ThemeProvider>
    </ThemeContext.Provider>
  );
}

function App() {
  return (
    <AuthProvider>
      <AppContent />
    </AuthProvider>
  );
}

export default App; 