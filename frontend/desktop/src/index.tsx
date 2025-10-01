import ReactDOM from 'react-dom/client';
import './index.css';
import reportWebVitals from './reportWebVitals';
import { Authority } from './components/Authority';
import { Basic } from './components/Basic';
import "./configs/App";

Authority.init();

const root = ReactDOM.createRoot(
  document.getElementById('root') as HTMLElement
);

root.render(<Basic />);

// If you want to start measuring performance in your app, pass a function
// to log results (for example: reportWebVitals(console.log))
// or send to an analytics endpoint. Learn more: https://bit.ly/CRA-vitals
reportWebVitals();
