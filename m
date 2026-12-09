Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802309;
	b=01XD+RwvkfxmqsBPslgD9ORByw+dUIenAKMPEibf++xnsdqJM4r8CdxAqV+EEAjBnGpf
	 awN3aoxXhoYOBEr03JLsVWTVqbtMfMS6f5H0syz9f8H1L9nnDs4PtWzSyEQSru4Jjqi5d
	 xXbbq8med/4OFTDNF9OQhJvU/6X1NTUajpMKVDuo1Y3wF5HKZc5TTNaUKecUtSWIAnHfx
	 DxWXJoblhaZojS4zQHQcrZFDONZ3hOaG0uqGnbiR/UwKr4bq0bi7mruvlc9lUMAjrgUu4
	 tEgKxT1HABi8jbWXdajeCAfeGKmQN2HMxCd6wcGRkBqkuY97DudMMY6JRw2oZfk+KHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
	b=jfLvMNO1Fz8rOa7AgUiJRuASUkPTzFE7Ta/PbjdQxN3/HhA3P/2qHIM2ibQDienOG06a
	 4+xMvsrDGwc6dHWhUcymrDoUP9lZjGpPprStD1r2DgMIJPjKJS4Ts1Zk2okBvEmUUHH+H
	 5Jm8iYzbOnD9GvlwpDzHilYZNhp66lAZ9itbVSlhECQlmTUN8Jkqtmk2MS+h9vlPIr7cL
	 wtsfPBoJfF3X1XjH+uddj8I5YUofCgCzeC7yK6C9+4FabhnB5p/cOBLOkIBO3x/qq6eYc
	 tjrMGL95Cfk5l0YYG2VKPZDuEmjX9q4mchh4TynVgObmAzVDyklc75WPNBe3l6GDkXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FBF606A690
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FBF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55995a9ca3so49115066b.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802308; x=1797407108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=uhcLBjGQOQOhECJ70LQnNA7FDX99X/Edqxvo7f0h2j9UuSfpWMqTgtuN+jvN8Z4kT6
         xLkocl17l7tp2ft5s44+NyF6mcAl2SDwWO/Xl6EnQRo2g5daIbOF//dE3Zo/S95JOlsR
         EyQMWfCSViS8aP6coSWLNSFDhOm3UdKu9eI08untRvyXt693SOj8G+KDfixeu2P2CthQ
         x1s4BqVFRSeeEg+kXZLyKJi3IioBgVe8ygkWBlaSiPptJdQvn1gPTRdoVFV0k0ZHtVYk
         afwV4+y8swiO41fBL7408b4IKlBYSdINwSh1AsEwncQgxY2Rq7nDXiQCcp+GZXTk8vy/
         KqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802308; x=1797407108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=U3HRkoTRqr8k5ro/RQ09pLdkzQcV5UtMHy7lfMwjTBH71I7/gCRr6a1RPTWOonTCme
         RKg0mjCgSbDlN5ry3W7TuI2iCv5y4LjEbvZqPjITuBQPBT2Jsxnp/R7PV55jE+NyZ4xq
         +BSDHVSLPnOILyhMxQCrrb2PdsFTJb6pC15FAUQerxbd1j9WR+e1Q0xFtsW+NcBddI2X
         TwBu41G26TGkaCCnq50BAyTf9f4qghPMuUiYmYMqY+Tz2Vujo+5XSGg35VZOf98/tLpG
         zT47GzQCrVcD2aZIsbit4z31+aVAyDx0TdUuJjMjbzeqOdkS+6rolOLxZLBoG+cV4Bv7
         kG9Q==
X-Forwarded-Encrypted: i=1; AL+hErF/bMCVVWLG8cbMdez+c5cr/AFF7L6iW3EXdizICg7sSiOBZTlLrmkFrizP4b3MWfRmjkqqrxWLe5T5L+CagbRE@vger.kernel.org
X-Gm-Message-State: APuU4Z+YFRcme7nNRV86toTiTIIls8oe/zxu9G+NSPTANNQYWS7xEKS2
	LQOhnJm7XpQ5TwPzQh0L7Ypq+miTs4DtFJzJkihNJQ0hw3NI7TPL7OEH
X-Gm-Gg: AZFdTZedkJUS6THKeb8qDcyr8N0mGtrJII5cHFVfAgQ0Kuqoz+QfyxLczwXQOLeiIml
	aHjh93uqQwmGAfX1cB3aDzmM2BZoa10kV/3VUAyXwhS7V0QS076R2d/jSEa3PVMnqC1PwsPdiWd
	sEMu0oFJGNy+ltsR9fMTwn+cpI7qijOYg48BUgD907OI0q4OPhTAHgHnjVnQ0FeEsoMzmI966iW
	V0d8oh6PSeTwRSdfefS7tkfkLlKsHcFg7nYTRba2TWfx31Ttu8JcpTvmCtRL9pBnveE32NqK3sR
	/6VlmQcEZ83Wt/uQ8VxmVIVdxNDFfjcpe3J0nVh7vF0HvFnVnuNyV5UWkUTeWSjfCUKmSUWyRXV
	+UnGwF+gx8mq3aPLaSpzwkRsKPhAPdR5NQE9erGQaaUe/L+Rnlqw8vM7+E1RzwPrOWqLLWLC5oj
	vhxxo4TcKay7ljxpHnMp9JrpU72SGGGQibXs/jmjBx4XAg6txNYwIECaqKorCIn+6PdmLXMWrHX
	s49GY8xZFEkHrp9pg/L5hUZnDssScn4XFGYmh8l6vyKj7CUbSotxZ4o4NZz0mN3N8mRN4VDhrmF
	ye/8X+g8JdUoKriGh9vMaiImmZ2M6aGnShDB5M9hWXJo1XsAMfkqoWrUGLmS7mKzCyScTZxx
X-Received: by 2002:a17:907:3118:b0:c34:1ed:54d9 with SMTP id a640c23a62f3a-c55960f5070mr103425166b.4.1796802307614;
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Received: from [192.168.1.152] ([95.27.158.110])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm56517866b.14.2026.12.08.23.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Message-ID: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
Date: Wed, 9 Dec 2026 10:44:58 +0300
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
To: devnull+fabricioakio.gmail.com@kernel.org
Cc: abelvesa@kernel.org, alexeymin@minlexx.ru, andersson@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, fabricioakio@gmail.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 lumag@kernel.org, martin.botka1@gmail.com, mathieu.poirier@linaro.org,
 robh@kernel.org
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
Content-Language: ru-RU, en-US
From: Nickolay Goppen <goppennick2004@gmail.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I've already added this in my series

https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

