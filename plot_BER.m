% BER curve of the QPSK receiver (values measured from QPSK_Complete)
EbN0 = [0 2 4 6 8];
BER  = [0.0750 0.0346 0.0123 0.00264 0.00018];
figure('Color','w');
semilogy(EbN0, BER, '-o', 'LineWidth', 1.5); 
grid on
xlabel('Eb/N0 (dB)'); 
ylabel('Bit error rate (BER)');
title('BER curve of the QPSK receiver');
print(fullfile(fileparts(mfilename('fullpath')),'results','BER_curve.png'),'-dpng','-r200');
