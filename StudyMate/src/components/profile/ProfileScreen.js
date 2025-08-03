import React from 'react';
import styled from 'styled-components';
import { FaUser, FaEdit, FaBell, FaGlobe, FaShieldAlt, FaQuestionCircle, FaInfoCircle, FaSignOutAlt } from 'react-icons/fa';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';

const Container = styled.div`
  padding: ${({ theme }) => theme.spacing.lg};
`;

const ProfileCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.xl};
  margin-bottom: ${({ theme }) => theme.spacing.xl};
`;

const ProfileHeader = styled.div`
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.lg};
  margin-bottom: ${({ theme }) => theme.spacing.lg};
`;

const Avatar = styled.div`
  width: 100px;
  height: 100px;
  border-radius: 50%;
  background: ${({ theme }) => theme.colors.primary};
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: ${({ theme }) => theme.typography.fontSize.xxxl};
  font-weight: ${({ theme }) => theme.typography.fontWeight.bold};
`;

const ProfileInfo = styled.div`
  flex: 1;
`;

const Name = styled.h2`
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const Email = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const University = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
`;

const EditButton = styled.button`
  background: ${({ theme }) => theme.colors.primary};
  color: white;
  border: none;
  padding: ${({ theme }) => theme.spacing.sm} ${({ theme }) => theme.spacing.md};
  border-radius: ${({ theme }) => theme.borderRadius.medium};
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
  cursor: pointer;
  transition: ${({ theme }) => theme.transitions.normal};
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.sm};

  &:hover {
    background: ${({ theme }) => theme.colors.primaryDark};
  }
`;

const SettingsCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.lg};
`;

const SettingsTitle = styled.h3`
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.lg};
  font-size: ${({ theme }) => theme.typography.fontSize.lg};
`;

const SettingItem = styled.div`
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: ${({ theme }) => theme.spacing.md} 0;
  border-bottom: 1px solid ${({ theme }) => theme.colors.border};

  &:last-child {
    border-bottom: none;
  }
`;

const SettingLeft = styled.div`
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.md};
`;

const SettingIcon = styled.div`
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: ${({ color }) => color}20;
  color: ${({ color }) => color};
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: ${({ theme }) => theme.typography.fontSize.md};
`;

const SettingText = styled.div`
  flex: 1;
`;

const SettingTitle = styled.h4`
  color: ${({ theme }) => theme.colors.textPrimary};
  font-size: ${({ theme }) => theme.typography.fontSize.md};
  margin-bottom: ${({ theme }) => theme.spacing.xs};
`;

const SettingSubtitle = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
  margin: 0;
`;

const SettingRight = styled.div`
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.sm};
`;

const Switch = styled.label`
  position: relative;
  display: inline-block;
  width: 50px;
  height: 24px;
`;

const SwitchInput = styled.input`
  opacity: 0;
  width: 0;
  height: 0;

  &:checked + span {
    background-color: ${({ theme }) => theme.colors.primary};
  }

  &:checked + span:before {
    transform: translateX(26px);
  }
`;

const Slider = styled.span`
  position: absolute;
  cursor: pointer;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: ${({ theme }) => theme.colors.border};
  transition: ${({ theme }) => theme.transitions.normal};
  border-radius: 24px;

  &:before {
    position: absolute;
    content: "";
    height: 18px;
    width: 18px;
    left: 3px;
    bottom: 3px;
    background-color: white;
    transition: ${({ theme }) => theme.transitions.normal};
    border-radius: 50%;
  }
`;

const LogoutButton = styled.button`
  background: ${({ theme }) => theme.colors.error};
  color: white;
  border: none;
  padding: ${({ theme }) => theme.spacing.md} ${({ theme }) => theme.spacing.lg};
  border-radius: ${({ theme }) => theme.borderRadius.medium};
  font-size: ${({ theme }) => theme.typography.fontSize.md};
  cursor: pointer;
  transition: ${({ theme }) => theme.transitions.normal};
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.sm};
  margin-top: ${({ theme }) => theme.spacing.lg};
  width: 100%;
  justify-content: center;

  &:hover {
    background: ${({ theme }) => theme.colors.error};
    opacity: 0.9;
  }
`;

const ProfileScreen = () => {
  const { user, logout } = useAuth();
  const { theme, toggleTheme } = useTheme();

  const handleLogout = () => {
    if (window.confirm('Are you sure you want to sign out?')) {
      logout();
    }
  };

  const settings = [
    {
      icon: FaBell,
      title: 'Notifications',
      subtitle: 'Manage your notification preferences',
      color: '#2196F3',
      action: 'navigate'
    },
    {
      icon: FaGlobe,
      title: 'Language',
      subtitle: 'Choose your preferred language',
      color: '#4CAF50',
      action: 'navigate'
    },
    {
      icon: FaShieldAlt,
      title: 'Privacy & Security',
      subtitle: 'Manage your privacy settings',
      color: '#FF9800',
      action: 'navigate'
    },
    {
      icon: FaQuestionCircle,
      title: 'Help & Support',
      subtitle: 'Get help and contact support',
      color: '#9C27B0',
      action: 'navigate'
    },
    {
      icon: FaInfoCircle,
      title: 'About',
      subtitle: 'Learn more about StudyMate',
      color: '#607D8B',
      action: 'navigate'
    }
  ];

  return (
    <Container>
      <ProfileCard>
        <ProfileHeader>
          <Avatar>
            {user?.displayName?.charAt(0)?.toUpperCase() || 'U'}
          </Avatar>
          <ProfileInfo>
            <Name>{user?.displayName || 'Student'}</Name>
            <Email>{user?.email || 'student@example.com'}</Email>
            <University>{user?.university || 'Example University'}</University>
          </ProfileInfo>
          <EditButton>
            <FaEdit />
            Edit Profile
          </EditButton>
        </ProfileHeader>
      </ProfileCard>

      <SettingsCard>
        <SettingsTitle>Settings</SettingsTitle>
        
        <SettingItem>
          <SettingLeft>
            <SettingIcon color="#FFC107">
              <FaUser />
            </SettingIcon>
            <SettingText>
              <SettingTitle>Dark Mode</SettingTitle>
              <SettingSubtitle>Switch between light and dark themes</SettingSubtitle>
            </SettingText>
          </SettingLeft>
          <SettingRight>
            <Switch>
              <SwitchInput
                type="checkbox"
                checked={theme === 'dark'}
                onChange={toggleTheme}
              />
              <Slider />
            </Switch>
          </SettingRight>
        </SettingItem>

        {settings.map((setting, index) => (
          <SettingItem key={index}>
            <SettingLeft>
              <SettingIcon color={setting.color}>
                <setting.icon />
              </SettingIcon>
              <SettingText>
                <SettingTitle>{setting.title}</SettingTitle>
                <SettingSubtitle>{setting.subtitle}</SettingSubtitle>
              </SettingText>
            </SettingLeft>
            <SettingRight>
              <span style={{ color: '#999', fontSize: '14px' }}>→</span>
            </SettingRight>
          </SettingItem>
        ))}

        <LogoutButton onClick={handleLogout}>
          <FaSignOutAlt />
          Sign Out
        </LogoutButton>
      </SettingsCard>
    </Container>
  );
};

export default ProfileScreen; 