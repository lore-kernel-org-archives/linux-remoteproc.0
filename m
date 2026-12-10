Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917207;
	b=NMod5IXvQgNnOuV99jY8dHR1XUf6yTbEY6AnKaWbuyET0PrhwekifKYWa7lhKT8pWqYt
	 LJzDFO7IFa5m3MCygYcNPbC53JAAubSMZdpao2MCdTXUP2uRPBpe03XFC2H7mV+hCLLcg
	 YpwW6kZjGhTsIp1Qu4qrAL950H+TWwbxt3TZ9W97a/p0L/lvb7Lcah88XwVgj40l/W/wb
	 tbIwyK5fOYWfdAKSxIjgqCeBx7lEe2xoArENID5HvggBllBGB0Bci3vZQsYciVwVTPSek
	 ii4ihALVDpL/A2HxmdKaPyRwWgS34Cl6rwjfVu+FRVogoWG051A2L7m6LpzU5Ksw4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
	b=RlwdKz3sfEIxQmrf22em894cQx9HGmAYAZ1shWpqxGD1edRo4ccJPxxWLF51eX8argT9
	 GS2HNHhRZ+atJr2/FO+8/oHZgkYklk5LGlTHuFlPC4OpCKro/ceNZWAbtkLut7Jals2se
	 haX8hW1AZ10b1NWVLGIXD/6sd8C8EjlFBvZbdyTnKplXpfx8yx/UUrIvVG9t60OmKROFc
	 UPlJ9dXAfpkk1LT1xSuUnOHtOtH/X2XvjR3YJuszHsnJEMDvKmR4iHkPD66XW2O+eMhp5
	 xsiFfL3YV36QNBXLyoCo6uzXVWsYkZgtn4hO2niiPq7TKOVO5zcKCD8odzBw+DHEahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E4B60A262E
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E4B60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2731511a12.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917206; x=1797522006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=vmoKS2pB78tETAF1sGwJH/FgzBKfXzq6Z9FYcFWh7HlASAdonKP2aLoujOj4Mw5HsO
         L4BQoDeUaA6OHPs4TeZ1mgNvHSTjNBBoNBwqerTypcEdsbbdmF3eYa+fjb8jo5eIQ3X2
         E/yeWG+diXmaFDB8AqFdjpdnh6WRYgnwUdhAJikaK7272QkDpNXiVCHBPmqm0boQgLYj
         FvECVRvCZQdnFaqiby2D/0lr+vSACp+ioek/q4eEBygGERiEotdfpcqIgC1Nvvsk01RI
         c2QIcHmrfEJQIG1CPvag6hRB3fzVwZWTQpxZAzocVuPErGpqm1GjB8HJ2JwROUJx5PeE
         5luw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917206; x=1797522006;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=FTd7d8p1woAqLoHnwpxUl4scaZ/5EyNe4Eew7JGO6mZbIFHcrQVvFiUJ1mRNA9b7hT
         JyJoWgfR63XH5qOlMkuZOxuprdWbNLAg6PhoH/bX4YbWOdK3HKRZwmc1uBrVK3hnbCvf
         S2pH0mg3nE3xGvbU4RVHrYKKV0uDvgxC+vErTI3mpz7iGjlzOrSrf7f6jVGIuaE4Ng6W
         /9l0nTvIf8NyekpcLW5hktKcyu0xbSsFRNNv4LPDT5ufLHxgxLAx7V3yuOGBuxVKpp6u
         HMeBGCyVyzkL1tTnJzbxgijjEbtuVK5mxfYq2+EDFpJ3qPsGsrhXUoszSHoWdYsoJceW
         mERw==
X-Forwarded-Encrypted: i=1; AL+hErHtc9lclVW2fEhra4eM2llRujm9huNQmprTOGdlnUOif8RTAOw+23AIvPmyXe6bGzERe2Q1o7gvzpvzu4mOLjU8@vger.kernel.org
X-Gm-Message-State: AB4q+uEb38IoPr3lUjLnRYtviLwQbweB93nJPPXfMSHZe0KEuu69uEj5
	Vq9mOmPZLnxaaf1XU4ePuaw0sDz1x2Rb0AhkYxQlcQ25WK2U/HJZlHym
X-Gm-Gg: AZFdTZcxwo23gjOr5mUzROyBDPZQg2kOOJ2dRB/5jHe9CNVhsDnPp60Jf3W7WvcpOdQ
	WohmkkEliUFoWtRj35F0ah7Zxda0w9rUhHo/MZuL0q/DQZQaNVKEY2IvSZbUjbItHWWw2znLGll
	h+bfDDr33pu68XI6/B4dHNFlJzaRJetVa5ot2YjMQ2UcbZHhf6SI5CP/Kr+RLSDs66e1Vn4Bj6u
	ILjBX6tVg2S5VBND4XE2LFgRI2aNIrHJhfCDwJer8ytI0/QC4/8bFJ5ht796rQ43/GKbGzFTKLY
	mK638oVjR+MLa7VRBA7IJy8E9HnaZ+AllCFlwK/0Wo5DZd9kCOqKx1ww4XmdEVt7YPIaZeW863L
	MfI+bPIee4IixhN9oRUcx8TB749AQGVTYb23H51qsnRdVsC81e0+GylGsV7ReLnxuWa15cwEjoO
	3/sIdskLvghQzn8SbCyNOBCcDIfFHjel37BQSScg0e48IwKRu1fMNwmOA2hL13DB9gKbgzD+/6x
	Qgrct0G0Gf+DqzFdcUFj7RjAX6AOMSpzjITD0n/GK47210RHxr5IH59k41HmPpNL281yUeQRX6W
	uTiAZOa7ToYDtZ94P0YumCNvC52mKeJ/G0b6l6APWO6jCKY2Fr3QqYqU8JxCPw==
X-Received: by 2002:a05:6402:1c1c:b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6be65e577c8mr3347296a12.36.1796917205458;
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Received: from [10.243.153.52] (m-37-0-165-148.cust.tele2.lt. [37.0.165.148])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm1810193a12.22.2026.12.10.07.40.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <1c9643b4-b5fc-4bc9-acdd-709358162375@gmail.com>
Date: Thu, 10 Dec 2026 17:40:02 +0200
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
 <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 17:33, Konrad Dybcio wrote:
> On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
>> From: Vitalii Skorkin <nikroksm@mail.ru>
>>
>> Mark SC7180 as non-secure so user can run arbitrary programs in
>> non-secure contexts on it.
> 
> Have you tested that to work?
> 
> Konrad
I tested hexagonrpcd on Samsung Galaxy A72. Light and orientation report
correctly. The proximity sensor is virtual and doesn't seem to be reported.
I tried pointing the daemon to /dev/fastrpc-adsp-secure instead - didn't
work.
