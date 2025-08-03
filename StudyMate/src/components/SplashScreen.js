import React from 'react';
import styled, { keyframes } from 'styled-components';
import { FaGraduationCap } from 'react-icons/fa';

const fadeIn = keyframes`
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
`;

const scaleIn = keyframes`
  from {
    transform: scale(0.8);
  }
  to {
    transform: scale(1);
  }
`;

const spin = keyframes`
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
`;

const SplashContainer = styled.div`
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, ${({ theme }) => theme.colors.primary}, ${({ theme }) => theme.colors.primaryDark});
  color: white;
  text-align: center;
  padding: ${({ theme }) => theme.spacing.xl};
`;

const LogoContainer = styled.div`
  animation: ${scaleIn} 1s ease-out;
  margin-bottom: ${({ theme }) => theme.spacing.xl};
`;

const Logo = styled.div`
  width: 120px;
  height: 120px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: ${({ theme }) => theme.borderRadius.large};
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto ${({ theme }) => theme.spacing.lg};
  backdrop-filter: blur(10px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
`;

const Title = styled.h1`
  font-size: ${({ theme }) => theme.typography.fontSize.xxxl};
  font-weight: ${({ theme }) => theme.typography.fontWeight.bold};
  margin-bottom: ${({ theme }) => theme.spacing.sm};
  animation: ${fadeIn} 1s ease-out 0.5s both;
`;

const Subtitle = styled.p`
  font-size: ${({ theme }) => theme.typography.fontSize.lg};
  opacity: 0.9;
  margin-bottom: ${({ theme }) => theme.spacing.xl};
  animation: ${fadeIn} 1s ease-out 0.7s both;
`;

const LoadingSpinner = styled.div`
  width: 40px;
  height: 40px;
  border: 3px solid rgba(255, 255, 255, 0.3);
  border-top: 3px solid white;
  border-radius: 50%;
  animation: ${spin} 1s linear infinite;
  margin-bottom: ${({ theme }) => theme.spacing.lg};
`;

const LoadingText = styled.p`
  font-size: ${({ theme }) => theme.typography.fontSize.md};
  opacity: 0.8;
  animation: ${fadeIn} 1s ease-out 0.9s both;
`;

const SplashScreen = () => {
  return (
    <SplashContainer>
      <LogoContainer>
        <Logo>
          <FaGraduationCap size={60} />
        </Logo>
      </LogoContainer>
      
      <Title>StudyMate</Title>
      <Subtitle>Your Academic Success Partner</Subtitle>
      
      <LoadingSpinner />
      <LoadingText>Loading...</LoadingText>
    </SplashContainer>
  );
};

export default SplashScreen; 