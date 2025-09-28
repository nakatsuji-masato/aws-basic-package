import React, { useEffect, useState } from 'react';
import ReactDOM from 'react-dom/client';
import './index.css';
import reportWebVitals from './reportWebVitals';

import { HashRouter, Routes, Route } from "react-router-dom";
import { Home } from './pages/home';
import { Page1 } from './pages/page1';
import { Login } from './pages/login';
import { Authority } from './lib/Authority';
import { Buffers } from './lib/Buffers';
import { PasswordNewRequest } from './pages/passwordNewRequest';
import { Header } from './components/header';

Authority.init();

const root = ReactDOM.createRoot(
  document.getElementById('root') as HTMLElement
);

const Index = () => {

  Buffers.setMessage(useState<string>()); 

  return (
    <HashRouter>
      <Header />
      {Buffers.message &&
      <div className="shortMessage">
        {Buffers.message}
      </div>
      }
      <div className="content">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/login" element={<Login />} />
          <Route path="/page1" element={<Page1 />} />
          <Route path="/passwordNewRequest" element={<PasswordNewRequest />} />
        </Routes>
      </div>
    </HashRouter>
  );
};


root.render(<Index />);

// If you want to start measuring performance in your app, pass a function
// to log results (for example: reportWebVitals(console.log))
// or send to an analytics endpoint. Learn more: https://bit.ly/CRA-vitals
reportWebVitals();
