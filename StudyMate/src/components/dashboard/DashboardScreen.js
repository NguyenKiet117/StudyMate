import React from 'react';
import styled from 'styled-components';
import { FaCalendar, FaTasks, FaFolder, FaTrendingUp, FaPlus, FaQrcode } from 'react-icons/fa';
import { useAuth } from '../../contexts/AuthContext';

const DashboardContainer = styled.div`
  padding: ${({ theme }) => theme.spacing.lg};
`;

const WelcomeCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.xl};
  margin-bottom: ${({ theme }) => theme.spacing.xl};
`;

const WelcomeHeader = styled.div`
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.lg};
  margin-bottom: ${({ theme }) => theme.spacing.lg};
`;

const UserAvatar = styled.div`
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: ${({ theme }) => theme.colors.primary};
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: ${({ theme }) => theme.typography.fontSize.xxl};
  font-weight: ${({ theme }) => theme.typography.fontWeight.bold};
`;

const WelcomeText = styled.div`
  flex: 1;
`;

const Greeting = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const UserName = styled.h2`
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const Motto = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
`;

const StatsGrid = styled.div`
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: ${({ theme }) => theme.spacing.lg};
  margin-bottom: ${({ theme }) => theme.spacing.xl};
`;

const StatCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.lg};
  text-align: center;
  transition: ${({ theme }) => theme.transitions.normal};

  &:hover {
    box-shadow: ${({ theme }) => theme.shadowHover};
    transform: translateY(-2px);
  }
`;

const StatIcon = styled.div`
  width: 60px;
  height: 60px;
  border-radius: 50%;
  background: ${({ color }) => color}20;
  color: ${({ color }) => color};
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto ${({ theme }) => theme.spacing.md};
  font-size: ${({ theme }) => theme.typography.fontSize.xl};
`;

const StatValue = styled.h3`
  font-size: ${({ theme }) => theme.typography.fontSize.xxl};
  font-weight: ${({ theme }) => theme.typography.fontWeight.bold};
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const StatLabel = styled.p`
  color: ${({ theme }) => theme.colors.textSecondary};
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
`;

const SectionTitle = styled.h3`
  font-size: ${({ theme }) => theme.typography.fontSize.xl};
  font-weight: ${({ theme }) => theme.typography.fontWeight.semibold};
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.lg};
`;

const QuickActionsGrid = styled.div`
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: ${({ theme }) => theme.spacing.md};
  margin-bottom: ${({ theme }) => theme.spacing.xl};
`;

const ActionCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.lg};
  text-align: center;
  cursor: pointer;
  transition: ${({ theme }) => theme.transitions.normal};

  &:hover {
    box-shadow: ${({ theme }) => theme.shadowHover};
    transform: translateY(-2px);
  }
`;

const ActionIcon = styled.div`
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background: ${({ color }) => color}20;
  color: ${({ color }) => color};
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto ${({ theme }) => theme.spacing.md};
  font-size: ${({ theme }) => theme.typography.fontSize.lg};
`;

const ActionTitle = styled.h4`
  font-size: ${({ theme }) => theme.typography.fontSize.md};
  font-weight: ${({ theme }) => theme.typography.fontWeight.medium};
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
`;

const RecentActivityCard = styled.div`
  background: ${({ theme }) => theme.colors.surface};
  border-radius: ${({ theme }) => theme.borderRadius.large};
  box-shadow: ${({ theme }) => theme.shadow};
  padding: ${({ theme }) => theme.spacing.lg};
`;

const ActivityItem = styled.div`
  display: flex;
  align-items: center;
  gap: ${({ theme }) => theme.spacing.md};
  padding: ${({ theme }) => theme.spacing.md} 0;
  border-bottom: 1px solid ${({ theme }) => theme.colors.border};

  &:last-child {
    border-bottom: none;
  }
`;

const ActivityIcon = styled.div`
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: ${({ color }) => color}20;
  color: ${({ color }) => color};
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
`;

const ActivityContent = styled.div`
  flex: 1;
`;

const ActivityTitle = styled.h5`
  font-size: ${({ theme }) => theme.typography.fontSize.md};
  font-weight: ${({ theme }) => theme.typography.fontWeight.medium};
  color: ${({ theme }) => theme.colors.textPrimary};
  margin-bottom: ${({ theme }) => theme.spacing.xs};
`;

const ActivitySubtitle = styled.p`
  font-size: ${({ theme }) => theme.typography.fontSize.sm};
  color: ${({ theme }) => theme.colors.textSecondary};
  margin-bottom: 0;
`;

const ActivityTime = styled.span`
  font-size: ${({ theme }) => theme.typography.fontSize.xs};
  color: ${({ theme }) => theme.colors.textSecondary};
`;

const DashboardScreen = () => {
  const { user } = useAuth();

  const stats = [
    { icon: FaCalendar, value: '3', label: 'Today\'s Events', color: '#2196F3' },
    { icon: FaTasks, value: '5', label: 'Pending Tasks', color: '#FF9800' },
    { icon: FaFolder, value: '12', label: 'Resources', color: '#4CAF50' },
    { icon: FaTrendingUp, value: '85%', label: 'Progress', color: '#FFC107' },
  ];

  const quickActions = [
    { icon: FaPlus, title: 'Add Task', color: '#2196F3' },
    { icon: FaCalendar, title: 'Add Event', color: '#FF9800' },
    { icon: FaFolder, title: 'Upload Resource', color: '#4CAF50' },
    { icon: FaQrcode, title: 'Share', color: '#FFC107' },
  ];

  const recentActivities = [
    { icon: FaTasks, title: 'Task completed', subtitle: 'Math Assignment', time: '2 hours ago', color: '#4CAF50' },
    { icon: FaCalendar, title: 'Event added', subtitle: 'Study Group Meeting', time: '4 hours ago', color: '#2196F3' },
    { icon: FaFolder, title: 'Resource uploaded', subtitle: 'Physics Notes.pdf', time: '1 day ago', color: '#FF9800' },
  ];

  return (
    <DashboardContainer>
      <WelcomeCard>
        <WelcomeHeader>
          <UserAvatar>
            {user?.displayName?.charAt(0)?.toUpperCase() || 'U'}
          </UserAvatar>
          <WelcomeText>
            <Greeting>Welcome back,</Greeting>
            <UserName>{user?.displayName || 'Student'}</UserName>
            <Motto>Ready to boost your academic productivity?</Motto>
          </WelcomeText>
        </WelcomeHeader>
      </WelcomeCard>

      <SectionTitle>Today's Overview</SectionTitle>
      <StatsGrid>
        {stats.map((stat, index) => (
          <StatCard key={index}>
            <StatIcon color={stat.color}>
              <stat.icon />
            </StatIcon>
            <StatValue>{stat.value}</StatValue>
            <StatLabel>{stat.label}</StatLabel>
          </StatCard>
        ))}
      </StatsGrid>

      <SectionTitle>Quick Actions</SectionTitle>
      <QuickActionsGrid>
        {quickActions.map((action, index) => (
          <ActionCard key={index}>
            <ActionIcon color={action.color}>
              <action.icon />
            </ActionIcon>
            <ActionTitle>{action.title}</ActionTitle>
          </ActionCard>
        ))}
      </QuickActionsGrid>

      <SectionTitle>Recent Activity</SectionTitle>
      <RecentActivityCard>
        {recentActivities.map((activity, index) => (
          <ActivityItem key={index}>
            <ActivityIcon color={activity.color}>
              <activity.icon />
            </ActivityIcon>
            <ActivityContent>
              <ActivityTitle>{activity.title}</ActivityTitle>
              <ActivitySubtitle>{activity.subtitle}</ActivitySubtitle>
            </ActivityContent>
            <ActivityTime>{activity.time}</ActivityTime>
          </ActivityItem>
        ))}
      </RecentActivityCard>
    </DashboardContainer>
  );
};

export default DashboardScreen; 