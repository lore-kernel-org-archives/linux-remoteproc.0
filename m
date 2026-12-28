Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469583;
	b=UhuDTVXMThw8keorXk5AOhYF4pIENTIEwiZsOSk7bZ3vRgbN8bJygAjAkHYCxEee8mP6
	 d7lYNz4OANVDKbpjyf156zbqQpnXZhXapj6vK8lWy+nXdEE42v+e1onvR/BuSx+6o7iHF
	 4hqUZMXsXR/WwKa1fXNEZAOw82ZMQdH2HuBWWbocBS+I86z7LXnam+TDUcO1OiO7m6Hqc
	 lPUYw9+1PH7NrOZzfpR4oNLN+UA83Y9EqQZWdQzhNHks0rXguH0LX5MNUWoCV0i07MKsE
	 n72EsK726A3pAwBGuk1fsiKbKnSp2nEzzsF1rvCyZ/YhPEToztzTXkx83WpLShwoXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
	b=dT9woEWaLsVLmalteChOdawswChFAonV8jyHDg2lzdKefqR0OaobRCqUU2i85AP44DTu
	 o/fdLqO9BsjG7AJE8hER5Vsw7U/hkPdBvRh3GR9k6QSXDwtr2VtIhMk4cB9NCRhqTnVB7
	 6w76WgL0apxf3uRdQLkYUg7Pqat0hnPh+arMmgthVPsbX+Vn6zeuXm60QX/JP9pT70ePV
	 LXq2uINFkWFjLLa5Ph87Bn0fOLdL6IRHmPRCJOgaQ8EMmQEiJXxM802IKyE/dY7kI4feM
	 q87pK4Pc/ar4GhTiWojAGuItZ/IazlrKZJL+sORcCOD2DVcazGfNYF6ckE/7jzEP4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E739606A687
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 14:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E739606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so2811936eaf.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 06:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469582; x=1799074382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=vY6ksY9ME9wNCyQNjcp6URgp10s76TSPL99kivw6TPrhxfuK0YEA4SxREFRpy3Ws7a
         aAeZjIshdMO7bkVaJ4X/WeBaL1/8GALSccKn36Txi7+T2Bu6QtssvhUPVi+v/wYujwXh
         kk5s7Wk6r1K9dT3MoGldgk//6Xp6eHS1qH84/rZ4MowUfkSOWcsIN4Le26qGrqvsJpwi
         WExdYfXrnJlkaGJ6vhNmQS20tZX+C1ToE+O+vO/UOKop3wUmNnWMcIAShDx8G6EJFk36
         T8kidEC97TiZokoOLObvKuGhfcfoDQYNAUSjx3C9FP9UtsTcWClLxiLmftCP26jwFpcW
         sETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469582; x=1799074382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=bZtaSL5E7cTxjrAHWPKvPIFUMBZkW2iYex7J2/MWh78VyQdK8jk69/B0uBt/jPd/3g
         K+M3ow0iZinwjPWTLGLUrjxguyjBbqdjuJTF8ww0TAn5Nqr38wdGy+5G7EyOf3soV4vU
         77sa5NN/eke1nJSNnbdyUurpQi5YTw50X+NVPqKZFUwc3/eny8DDk4iCo5vw/66wKF66
         vM/j0xvRtruKTYJDrbeIhYHID9cXiYpBZvfGJAGneuqL6zZ+5nDwTokzRvbvkHyon46m
         S/Z8OSWRaaVogUls2RZgkB02xgzWRTO/3la4gSu0xR0IZKL8hDsBNNvO2V/25M6adhwU
         IwFA==
X-Forwarded-Encrypted: i=1; AL+hErHZc0kR+K/o7ENMMBWvsJkp4/qNKNvUrLjJF8Pc/kpC9r4FzV2GheP6VY5bMVjNdWIa05QXhPIErnzEdqc3v8BE@vger.kernel.org
X-Gm-Message-State: AB4q+uGo0YSwkU6qvz7SHfnBuCCQR1g/lFHI6xCmiTsy0HukaG1d+YWP
	QFEKPx0tcyT6gU7c6ffj4H2SdVjvZ8yUArFTZdtisr4u1i0HBKZVk0DChtMt1Uh3
X-Gm-Gg: AZFdTZfFskEJElqtiUYR5jkAPwU+MKxCUXpfUqkzWsR9+6oNbe67QsFBKsEgoGOcu69
	uZBlxgtH1j1GR5Qer0byRJ4n18rG4efbYf3ELS+/eVf9dDZuEhftaL7t/YpYD/44phxZC9kvG5l
	w+xLZ9rPcW9kiUQpjAgS/NyFz7nbPWGFKN7a1QomOcK86Y8mkTm7iD1mn6v+S1uqg0PDaKr/z6Q
	mE7ua/tzxu1ZwsYkYGTckpYUKr9/+Eo5xWM3QTK7Tsd299rzQbFnY1rEKksdF6syfjTfmTt8HKW
	HZkwzObKPty+qfqoBqlLUHMrU5Ys734QJvcNM9beVz4Tem/ECotRaEeECgyLrMPNSGdE68lxk+8
	XG+ENt0mgztokVsCiPGslwLTVGobEvPVcl0ILNvMaFXmT6Fl2uio9Wo8Mr/cPb+BeqI500u81Hc
	wsdC2AmoRCUzQSPBBLom/qs8URlFlBFWGyL0mrL51tbfmKNx6uJCsjoOBM96CjArAQsZ7GST45U
	8dT3k25RipNVVmVhkqltNtkmb+Q+R2DSXAY4/Ky1bXhMxUBfF+kkSJoV82G8gwXjzBRYaBbE1kj
	8/kD/Tr0sjnNnONKItyhjV+OOFWYacoaAuFpxAd9Ok2ntDxVVcADiHSY3wcyQZ6/b4p3mElCtwA
	x7ffVLB6SFiSeUZhVbUD0cLt7ZA2Yc/qe6kktYDM5ITWFNaoeP9Tu+pg7+kV54TrIFblQoBPTxd
	cuVEFJDX0JO0FmIgmtkXXW3BpnLbN2d43aUva5MKxOlfceAwanCKJI
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr16380544eaf.81.1798469581944;
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm17828645fac.11.2026.12.28.06.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
Date: Mon, 28 Dec 2026 09:52:29 -0500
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
Content-Language: en-US
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

Thanks for building on my patch, and for the clear explanations.

I have a fix for the send side of the same driver that I have not posted
yet. On a Samsung Galaxy S5 (MSM8974Pro), the RPM sometimes stops
answering during boot, because __qcom_smd_send() moves head after the
header, before the data is written. My change writes the whole packet,
then a wmb(), then updates head once.

It touches the lines next to the fTAIL one that patch 2 removes, so it
will conflict, but it does not fix the same problem. I plan to post it in
February and will rebase it on your series.

I can also try your series on the S5. I can't test GPS there, but patch 2
changes the handshake for the RPM channel too, so I would run repeated
reboots with it. I will reply with the results.

Best regards,
Olivier
