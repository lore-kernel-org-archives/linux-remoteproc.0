Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767953;
	b=JGfTGFp9HVQBh2+hqnUtjB4WlR7JSlSyRi8O2MR0yDwl7V9EhGZJ6WLBTsnf3fHIl6P3
	 oTWHU0U6V7ZG6g7Lhki38Lb0jgYIOCVgtLp8P/lNp/ml05CSRam+V5OXGaGWJbSk+Ekxh
	 4Yu20UurRo/8FGEPcKJKZs8GeNccKUlmYzeVkMFdv0+mklomGkqiOW/zvtFoXrt9oaihB
	 pyw3ljEnYvYTGPtF9ZjdI5HvbTM3A/lxI6Sj9kttaudEZc6PQVD1sE5RCKeQ5HLnI8EDN
	 BwX4ZMvirkjNyM0NTXtN8Bkv/c7Y0I4fcFgTpTyAVSPE7JFlr1fpo40bSw1nBTQeTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
	b=hWcKNnGBD1uYr2X007Yd8wJFaPDf3s8v+2k2TRYPNtmf/zs2+KexrHiAMyQ/K9QLoJ2m
	 q0C8SacrKXLlWqRLMWh9Mzqfbbc+mokX0jxxzGWJ/A7/kzcagjBCK/UqIVrSG8ZAfzyyC
	 FcVj+nZoAr0hlkSrUmwQ0HyE7VYGe0vF/CJHfNYL6psWJNwjEdt7BTmNpBKSLHW8DoyGm
	 yEQcf5VWlGuLY4cPpFX/mWEQPN/TXIna8U2OTGmsy1eRS/3umSjH0F8bri+E7uOMokLno
	 9qS7uXZ2lR0CiukhSuNQH0r1pNxt6zp4XalKrdUrfT9e+DyvHrIt2aT2WxtBhBMhlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728F2606A684
	for <linux-remoteproc@vger.kernel.org>; Fri,  1 Jan 2027 01:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728F2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU1v2yJP
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c91e29ebaso1142088185a.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 31 Dec 2026 17:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798767952; x=1799372752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=wU1v2yJPSTUPle/oX1ICm4XPmDUysLJbAbt9tk4H8gHcUnxHe2fK6auNklrD8efRVD
         6j9xLx/xm+NMG7AWBxkXiZJGAmQJ2OJNG53QcBP6vklRsX5/t1oxZWOlq/3PxflF24Hb
         8I4esGFRBLtPyAFRdz1cyYYBISjgq55to9q28lT2u+nsanqMjvY36h9sRjVyOYNHeqdf
         +s6pJ/nJL8U3eoa6aBt2T4xhV07/HP56SZjN57k9HLgCbDkFlAvoLfllRggAQgDjEvvd
         zArCJMrDEcF0sCQmAUnT4ICPFQRTFl7UpMmVOpOV0/gEtm5f2igsoXLEmrADGfMFHSph
         D02Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767952; x=1799372752;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ja5A9pMusPPmcWbVA9AnOhgYMXWM7RdgSzeYcLGX50Y=;
        b=DEhPFP9TizS/vKbLa83eRF2zPWoelSPsZarL8i/U2EnpVXen9P1li0Tp9JtMrznEc1
         QqIL3ksa/ucgZvMfkNj+6WXgWyw8CmeNm/T/s2ITwME3Te57iOZDtUYOIZLOqPI2+p2S
         uFk7RsGRmEE+nTcSm5hakBI/MA/CsUVF9A0yIyo7CYGRMqc4jatGd2nUvjq1tzHFUerH
         JhuAASX5Rekms83v0DOkrw9wqIp8KyCPIKqnrO/IZnvWbISY3ze1XY/dEM9499qjKcFa
         oKRqEnwB+QQyw0w2Lr0zc0A2RTXEDhInxQkRJIJZ9evWf1oMeR7UD0nyIbpGb1A2lDmj
         jffQ==
X-Forwarded-Encrypted: i=1; AL+hErGkCvMfPX8Belcs63Y1BvPzY5nYW6F9B0mx5/0Ohei2t/e1FZ+F/L4Gsfu+HTJHV8d3WH5Ocfj4pNVYzb/21Rxk@vger.kernel.org
X-Gm-Message-State: AB4q+uGPqiWYu/B1VboktXIPbYdwLEfvSb/YKBDjP1GfTCI2CHhT9vLM
	7WMnXHwWV35/llkjT4OEtIcsIJR9X54DHI6N9W/EsPqtGWKkd0zkhgiO3TbBEj9RbLI=
X-Gm-Gg: AZFdTZe2Z2HiukVvtkPXyWKEZgNkiviA28LysnzVpmnXX7jAW88iiOOsRi1M8uVURXG
	GW+lT9gBQ3PbJntPSc3shqBqzKmm+Kkg3GB4SbMI9gx3ERp+YPm8+VmL4mC/hh1x1Z10rbkCvnL
	DzCS1RxA7kAKWVmXmmQIzgUCYHB2p7apA2xiML+nI/5jAflmJrtfMIJ6FF/TRs+6zSMmFor8oJt
	NoOd/AnKRWacI3TofWjdNv9kDAHBXMm+jpblsD3zXkCx7MNKQs+gMq2o+Ner2a6sD8FnNyM7Jvp
	N2Azj3bn6YDmARwZ+EkXPQdCAYnNenpNseCQEn2Jh18wP3yxUn7tWY1giYkIio/Bv+QK0jb0nrw
	77JS5+Kci0SjJA3td7875ZHg4b2Frk+3PJ4fYAuujzL8XKYHsAFDkW7Kur+JpeZHPuWLvVsXQp/
	tWH2N8sseWy717T+PIOLr3ifVIGOeBi47YTRC2RWE1TvkY+J++H5ZhW5ykFQFiZUIu/AUT4SZ+h
	WZ+tIgTvMDtjVfc66wkYAx7P4FnAdZ7r+xnr2tSCjaqYGB3CFVZkIZcVp1h0TFgICRxYaA+3sqB
	+V+hH60qqYi5+KiKZma2nY39nCHv9XmOYqVGpOgpOQiuU+LSJOr5Mzo6BohFIK/4BP4bYvUl+Bi
	BH7npBtnaeGircmmNIzI5kf27PJ0ydG7bGpqcIvL4FTedDnvt80fIWzMIrYvQiM1NHLW8CQZ9TR
	JgPULKw25ivH77hXNVXpLXlIzzmozr//Tpf1YLIn7StUIxnb1Yrmq3
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr6011571685a.27.1798767952152;
        Thu, 31 Dec 2026 17:45:52 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm2876436485a.21.2026.12.31.17.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 17:45:51 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <f9233949-f60b-4d7c-b193-441a410cf01e@gmail.com>
Date: Thu, 31 Dec 2026 20:45:19 -0500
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
 <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
 <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <VE1PR06MB70860622E0F44FCE258A62BB852FA@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

> Could you reply to the message RAM patch with these numbers, and your
> Tested-by if you are happy with it?

Done, I replied there with the numbers and my Tested-by.

I have also proposed that patch, with you as the author, for the kernel
tree of Omamobile, the Linux distribution I run on this phone. It is
waiting for review there.

If you send a new version of it or of this series, I can test it on the
Galaxy S5 again.

Thanks for finding this bug, and Happy New Year!

Best regards,
Olivier
