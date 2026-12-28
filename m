Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477589;
	b=W9/12RHpidYlnaqSwkRMiLhxDvGPoPkw6Gpm4eMUvcWSZOl8v+MgbHfoVqmzmfpG9LLN
	 RNPCk9BG1sWzCZhpHDaesC5Vf4Jo4S6GENeVV/D+FXpK0ZniWD06nbovxF8Ul8dIc4bT+
	 RdmFPkT1XKLL+6ALcLNCLk+Y8VaDLMh+8cP3HbGiN2mdqojI7QqUq0n+x6c03lZwcLlOK
	 FoPFwgiAkgdQ1Me7IZa2pYrrxkQqUmvo1E5ji2FhYCq3jie+ldHXINV3GYJz9uT93oI6w
	 5ee/AKg1cI7V+l8sgJ3zMDcr520bp6wlwODmvXheda2uWmPKHiOcEIsbZUsHQB+ZDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
	b=ctptYPsrxqeTp79iBq6Bu72DGgnXuRx5GetQOom41off1bfUnQPb95D0hElKn3i8rIvN
	 HfjUwC3JEjydTjelpfVPG1qTKYSqNXLSAgapPU/PaMp1GErORvSPpedPgrlO6JGURe5Aq
	 4GCfS23V2Qd1l+uebiyH8Kv51TFW6mkskXFzaFsHec22tUxNqa7o98KF+zuR1Hgs3tNO8
	 IPyDkHkBiWmIq8rjUZDwhA2yL4yniT4QNuYHuZtaEpvSFwfCrp+n0SJJxeOCsRmidYm/t
	 86gZhxLkhZxmEA4SnSvfs3b1gIs2UEx+7DxJj4uldWLGs9i8fNwRn95m7kmooZSGvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D4606A31F
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8eeYdlU
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-924912b2c25so48745176d6.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 09:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477588; x=1799082388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=k8eeYdlUclRXjFWoM4Hkkdly9nUmMDsbCpL/FZFk/S+RAZqGYl53mw03DwyrtA/uDW
         26qDlhdU81T4EjnE9K0fJsrf4gJQ1gk8cjuPqOgeAj1EmyPLjXYy+igO0GUTlXkm5Myx
         P8/5cYo1V/uPMoCIreFp+hmmszKHhesXD6QkYE2OBenaHfxvsaReEouKugitW0Jt7QmW
         /lEMcMI0S69xO0djeMMsBmQPwExpwfPEvuBgQwGfPn0zXsLNVkzXMJo/9pJOID4vuTe8
         DRHK+cXk17XN1jWYiGfVaqCl1hFk8AVcXGvJ+V+IzVcftRJR6bDm+CdYXHH5CebEHY7s
         HomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477588; x=1799082388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4ZJaVEKJ8Y3kxcUsi1ggrvZ5Lkr5D+rQwkruijOjrhs=;
        b=pyDgnyrnRTFfye/dI+I0qZcO+mA0yDWnEucykNZoEy6LbJI23yOLZk3ayFOi6jw8tP
         haO1MjP4wNFL9fyRj+II8T2HYpSAKtMfhsoJBop22GFyLe+wOm8Qz13i06AbeFlSeGN2
         4u/iWWg8lJxwzL9V2SsCMTxyzO8/pxsVtXCKYgW1A768U5rhZNhEy21R33m/22FToDk0
         x4/avOU4Ogwd4inU8Jq/LtVvHAu8+A5Gw76A9Sw3KnKeRqpxHSFw6y6AbMmHBy692Ff7
         InceyV6OLI19MJiME2yffF97gfz5NUoDIwvnDlrZ1JStTNgFpX3+HrVX+u4LHmLm7IAi
         m0Qg==
X-Forwarded-Encrypted: i=1; AL+hErGsCJ3BKi/5qPSseQZE6bLixS9UjeE5/B6UDbjioRXYdLyyfVNPGxJXrUQPw0dyt8XZsXNniaXa7+GiJIiWTzzS@vger.kernel.org
X-Gm-Message-State: AB4q+uH/YhRRIxq8uXgRzPFyC1UQIiNrbTczPf5U2/ymAMHGJsdfZmIE
	sLplFl3QVbTbio8V/FHQ5p27HMR1IS77sqROmvqiOCxhTI/6YhAcbEss
X-Gm-Gg: AZFdTZcqZUpZsIvI17soELaH9QEFFYhe3u+sw2o8jKbA//wUd74eanmBl8ZCEpBa0j0
	SkcY2Rnwb+OM2rsJluXCIINuNSclF6h8ib03crPkRqfXGN7Ma4z3p3Io8GzMNzzfmaXG2a3msdP
	uEkp4Tk4JkgqBws5L15w3MDDvKJReCOh2eYJfLAdoD5A2mQEJVtso4gtbXxFp7Etn4AMyTTn9Co
	5Z9kSOH3x4CSsldAukZxZlyD5R40L+slGN6ouvMGFvxlN+NJAO4bcqSTHKPjFKzOPlh9/QhUdO4
	hSg9hwFifeJ0Bt4m6rfW9AUsCJq/ZzUX7+t7EmGY7s8jGyaLX4ufGo9Y7v50wA2MFo7/8/jISbg
	UGcJqKxmZ+B/hgVXMrGvu0IT0HMceMEeL4LblyzpYHXLl/EyFQgJf9kOYhl1cPEv/0npvErj8XY
	G4b0p+EFTZQoAodpfprOe01izgICxGKx2HPOKR9p+InAmVrCFGp9W4D0CaVIRwD/0pMuE3TNNwL
	uS0lJXACFETqaO/KNXjFnrX/dx75bmoXxpitX1+vJdWyS1MW6jZGVE7qKJXrPsxj0XIKm0FOlOF
	NiOl13InxmTciDl9F/2qqg/iyxIkyPLJ1BKzhLhN6MnLUACnZ86KQIRmff/Fd/WpfTRGpJtK+NA
	Uefku8B3kYm6e1aoOnUHqkTYPl5dUcnTQ0mI3j/3nQGLpUbSx5FcgMrCqvFDMiXQCAdqUHT/a7j
	5/nYdLPyEuB5XDL1ruoSo3dQXC5GRaPZ8tLGy64XEWlH5/Umj/gpIw
X-Received: by 2002:a05:6214:4009:b0:926:4a4b:a6d4 with SMTP id 6a1803df08f44-9264a4ba839mr358538306d6.48.1798477588209;
        Mon, 28 Dec 2026 09:06:28 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm123760656d6.38.2026.12.28.09.06.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:06:27 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Date: Mon, 28 Dec 2026 12:05:55 -0500
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

I tested the series on the Galaxy S5 (SM-G900W8, MSM8974Pro), backported
to 7.3.10 together with my bounce buffer patch and your RPM message RAM
patch. The kernel also has other local changes for this phone.

Restarts that came back:

  all of the above, without my send fix:  45 of 45
  all of the above, with my send fix:     30 of 30

There were no RPM timeouts in the logs. Earlier kernels with neither your
patches nor my send fix froze in 3 of 43 restarts.

So your patches may well fix my boot problem too, but 45 restarts are not
enough to be sure, and I did not test which patch makes the difference.

The modem is not running on this phone yet, so this only covers the RPM
channel, not the GPS stalls or the large packets of patch 4.

Best regards,
Olivier
