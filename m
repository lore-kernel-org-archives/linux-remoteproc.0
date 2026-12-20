Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783439;
	b=cl4mzuil4HqJK+VPcjleHTQgX1l6tAuVay9PNWMiND0wrLEWKV9aQMV0EV5wmM7G4YRv
	 PXEDqFbjuPNmQqMPl5ZYnoRftDsT5IslB7n/hmdo3q5KnDtBHj059KU2bjTdd5kbmPcEs
	 5b4VQg2LQi5gvDUfJmsB73UOBfYBkk6G/J5xhoqpHKwjLudLFwqJTGXDWxmysPpVzL5gT
	 p3p59MGm4WbEYt8qZ1omxgXa5QNcbIXwnrXkjk+pxChJf/mpPJ8IO/qhglqXKx8ICVwza
	 YY7arRNN0yqBII+03KbmIwjy5+0LBLOGeI+p+yzYyHZZCxWX7nwnLayh1YvALkvJH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
	b=yoWg94h+QUGSJcqYZywRz5bb7reVgfp+NnWjS0OpLFgqeoiiH5mCkaxBnYNXLzx0l1S8
	 eHHtIMAJCinIISiTR2NkH2s1CuisAVpZQq+1qWqFd5DXqBfV0ZUcXC6aIkLYvUoezlLsG
	 WDF3EqjaYTdaLKX/BY/TW7uFDX00hKe8fLZWSl8lFzhuBsln5h8U8DpcDPJSH0Dfk+jdU
	 ZT6Hd+eOhiBhcGpx17eLsxfaJtW8IjGv/RGOFRkCo16iTHBJNksG27KEZNhm7cGLyvjMX
	 zRehBmA0J69VWq1QEv6m90EoDIqwklG0eZRXlN1pn8QMFy4mJf+mXYBJkLFj0IX0nTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D50606A325
	for <linux-remoteproc@vger.kernel.org>; Sun, 20 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1jrWHcn
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so1633305e9.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 20 Dec 2026 08:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783438; x=1798388238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=J1jrWHcnmahZCnKkoQqtlGxb5KEqJoQ2gtWRKQzU/yfP6pounxWstoHaf7SMpU35+P
         18sWzmC4JpMgDbJ2on++39mCp7jK2fMX9e1zBWvo0Gp7ntQRl9nt8VOsA6Rd3WTIxuDE
         iNS21owVe5AvL6w4CzZHA1+pcmGoOD+MpU0DWx3KnIARRX0/6Rvqz8hHgDa73ybAm9AK
         2SjdoZSqdtQX3hviTGeo3XOH93dq448FbZKPuKyMKMwtxhuOml5bBj5rwnTM/tTJtWve
         9ZF07s8FrEryos+/ks9whX3HZtm3QLI2gvm0dW7HabfHMTMO6XV0zH+4PPppWVg6OJsS
         RREg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783438; x=1798388238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HjgNGs2ix/X0hG2w546+p3h6kyqkswUnkIF3hFm67Y=;
        b=eU99bFODGhte1joCKUzu+zjaBy1dsOQmcCiV4RgAoSd1OFwRuQTa55TizubMNYpq19
         VeE5QxrSaT0Yyuv985dwgYhlMIv63EuVqUQw+n4GCJ7DJkpg8vyV8DKkNxYhZaL9XBK1
         pG+RdApN6v20Pkf6mLzp7e4kKHJAk5cuyISPVqxSz4jo3vk29Lx11zxTY1UQ7Q2FuVSs
         E8FSTZtl9yZMeTvdYR97fVUzbWn25dnqy7gF7Tgkjm+Uvfy+TaxMKG96UE0jccO/k6eR
         vsBk9gqIdm/cilSGnvhTXLhJomPNnGyZgokS1m6gnOrAUsAEUhNvq+ORz4Ht6Z8Lg/aq
         xkQw==
X-Forwarded-Encrypted: i=1; AL+hErGgIxgNzyI9uMKEC/DPnfQdTEoxrvq3FvUxgwXaq64P0r3C3hqY7rW84Z+0PNeMw7g5AxSxpyagOHL6Z/h877jt@vger.kernel.org
X-Gm-Message-State: AB4q+uFgcD0JfrbSeum5uipkIK58SpN7Y9jFuppUYhw/pFtpQ7JD6R+V
	5fUpugZuf1q656/iQeXUFkgXHA0ZW3O4be0aXJBO6Aehvsz0kSjd5em8
X-Gm-Gg: AZFdTZdSUbaGyFruePKj7n23DA/ugJTFIUFFAECAJvlkTlCcwrO+DmDrswLiILApclH
	jO8ZgbqMD7i3leabyJrCQvZWu5bJXj0TkkXlEmmyWi6qmUmE5DvVFn7xF095p38xvP6b5LWybV6
	zP5qh2NwyJy+5DmuIelQbXwyKxHY842/46RUcYb+1qZSNUJYE9stfJSTcHkj35ON3UjVGQPDz6U
	OTq2iV4L7hd4Lg53F5iTKbRgH3BTSrByFCF/2R7GC7+AyqAdk2RS9vWun39P3jXbqjj+R3dGyrB
	RDD4n2xHmTUL5a4eWbGlqUkNkynD5uIk34aKRNWKU4y8qPzCDGI076eLOz8GmnMsLuziNqvzW7B
	buJr+9hIgWGwBQIV92tfPg/zWsBi2/5zjbTydC2HevBFVn1I3tkHiXy+/OwByV0Mp6yb2UrsT8E
	lfVBz+i5bry43l3SX2QggZf6iUYP1G1stmrmOpVUPhI7SH2QAtwloUnk0KpXGXO4hbVOOyhWACK
	dKVm943cw0CLY5+V/gErwn/JXlR88v6NsCxUhToqzitJFaSAtPyBP6ifh4/F/RfRTs3CtnGKCYn
	i5pyCeKmfKDVGnAlpQQulCoD9qwUxv3+GAjIOrjQipcmKttxTB08OqlLvx5Wg+IyHC60csyv7Q+
	+lO//UzN28e5QqpPzYJI2hTRKRkrMI/x4uVI=
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr53069415e9.2.1797783437571;
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm147496475e9.13.2026.12.20.08.17.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:17:17 -0800 (PST)
Message-ID: <e6065176-faa9-4334-b6a7-6f81f4e7b11f@gmail.com>
Date: Sun, 20 Dec 2026 18:17:15 +0200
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
Subject: Re: [PATCH v2 0/3] remoteproc: qcom: pas: Add Camano remoteproc
 support
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with the Motorola-signed
firmware: ADSP, CDSP, MPSS and WPSS all load and report "is now up", and
the modem stops cleanly again.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
