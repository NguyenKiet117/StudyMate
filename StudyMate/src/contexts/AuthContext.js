import React, { createContext, useContext, useState, useEffect } from 'react';
import toast from 'react-hot-toast';

const AuthContext = createContext();

export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  // Mock user data for demo purposes
  const mockUser = {
    id: '1',
    email: 'student@example.com',
    displayName: 'John Doe',
    photoUrl: null,
    university: 'Example University',
    major: 'Computer Science',
    yearLevel: 3,
    createdAt: new Date().toISOString(),
    updatedAt: new Date().toISOString()
  };

  useEffect(() => {
    // Simulate loading time
    const timer = setTimeout(() => {
      // Check if user is logged in (for demo, we'll auto-login)
      const savedUser = localStorage.getItem('studymate_user');
      if (savedUser) {
        setUser(JSON.parse(savedUser));
      } else {
        // Auto-login for demo
        setUser(mockUser);
        localStorage.setItem('studymate_user', JSON.stringify(mockUser));
      }
      setLoading(false);
    }, 2000);

    return () => clearTimeout(timer);
  }, []);

  const login = async (email, password) => {
    try {
      setLoading(true);
      
      // Simulate API call
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      // Mock validation
      if (email === 'student@example.com' && password === 'password') {
        setUser(mockUser);
        localStorage.setItem('studymate_user', JSON.stringify(mockUser));
        toast.success('Welcome back!');
        return true;
      } else {
        throw new Error('Invalid credentials');
      }
    } catch (error) {
      toast.error(error.message || 'Login failed');
      return false;
    } finally {
      setLoading(false);
    }
  };

  const register = async (email, password, displayName) => {
    try {
      setLoading(true);
      
      // Simulate API call
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      const newUser = {
        ...mockUser,
        email,
        displayName,
        id: Date.now().toString()
      };
      
      setUser(newUser);
      localStorage.setItem('studymate_user', JSON.stringify(newUser));
      toast.success('Account created successfully!');
      return true;
    } catch (error) {
      toast.error(error.message || 'Registration failed');
      return false;
    } finally {
      setLoading(false);
    }
  };

  const logout = () => {
    setUser(null);
    localStorage.removeItem('studymate_user');
    toast.success('Logged out successfully');
  };

  const updateProfile = (updates) => {
    const updatedUser = { ...user, ...updates, updatedAt: new Date().toISOString() };
    setUser(updatedUser);
    localStorage.setItem('studymate_user', JSON.stringify(updatedUser));
    toast.success('Profile updated successfully');
  };

  const value = {
    user,
    loading,
    login,
    register,
    logout,
    updateProfile
  };

  return (
    <AuthContext.Provider value={value}>
      {children}
    </AuthContext.Provider>
  );
}; 