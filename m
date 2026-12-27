Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367955;
	b=mSKRSOKuR7AVHhWw5aXY1+EeinYion26FQrspaUBX2jUaKCWbjCDUIyS85QAihkWoyWr
	 3MYpc1RhreWruZKuN7Orf0xmFTEN3pgXuMVfAnGF3A6a3MruKXpo78YaK8LgIz2MwLuld
	 Fz79bCixB77qzbiKP3gphBMxVG4M3UEcs3fAgrsjkik289SzUPdQkNDfg4z9exQ4M70NC
	 A8ugkh3yvXkqsDHU6EN5frBBkuHLCzhUsjybAHG/bFvUkW5KuPcN0iD/7IA9uZvxbodKH
	 F2ZayMzwc6TxFGQy3z1LAZWq4M0j15eC/duqZnr62DiQpWE/+ovjPeWSitejdWsrHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
	b=XFsvIeRtByR1V5mefNHhongaVboDcjxP247ginXXH9zpnz0DGWWCY9PJMlfymJp6Lxh0
	 o+zTAuRLKlP3WZA0uv1wK7XnMxMTvJrCbNTvSVbbn87CZ5ay1PKowiSZ7IjFKx7RWgvxl
	 LO0b8cmfq0mlFiSRXTW8u+5YyuF8r2ErZkX9ZovvYIuDYQaL8SDQr1w/l7f+ZTfNDg/fw
	 WaPRYC34vempgkbxDqxsHPEZWCh9a/fqT6aplFSFGcBlqd0XlOjPI2cwKRKxvoPDYfiWK
	 UYhmPQbk9e3GgF6yKwIjFlyigQZLEKZxyypLOK47hWpfERT/DLq2gQeHPu6EsuZULRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCWqwi87;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82803606A320
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 10:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82803606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCWqwi87
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2508028f8f.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 02:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367954; x=1798972754; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=VCWqwi872x7e7v/SJ5wPcIo2CkOEix/4MfbIHEaFNluSmX75pZE5RYSRMgBNflnGDt
         z4GacVAWCyMIJklQ3wsFuFmk6BSm9PgKoVpx8U5bQwwSnm1SRJTFPzsCaeuwSXhCsnFk
         4so2M/ycO5494rY4A2Q5W3OyjACczKRRBYO0/N+FzBDILt9DEiDKpf/3IzxJK0fNqASC
         WyUkeHunzjO+vgBjfMPww+7IjL0Xt7F5I5tc6A4i8z+NxCiRh1XHmio+Zm0GDIJfcine
         Lst0ZTl8icaLvMq6eHWMLTi9xWcLYXvAcbYspI1g6zIs18hJgy6CkoeadgNsmuKz4AZ4
         gzyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367954; x=1798972754;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=qMYg2+IZ2FCFOVkn97iFToEAciaev+S6GfXYY7pTmlWzNaWbnb7AUg7JH1wqT+971p
         Sw2OybqEiGIGI5Jqli6FAD2oVm9oQ0+bVumg7OAbeAbOZ7hh+adYUlk8v5InrCZeZpbB
         ELK16xytGDsV0VWDwh322QvTRZ8AfbsKDYlar77ls89cS6C8LRLO58BF0jOn61xC93i3
         WVlyI9v192d0E2Lg+1Vqrs0Th/wBQSyCvKEgvjhtizZly1/ue/Agufzul6hqEOC/3s56
         s7rk8gkALv8J96nmCqoDUjmEY0FSTlqVT3R6BVVDHvC/XWbeuyZPvOvY+kr+U1sRw1b/
         4G2g==
X-Forwarded-Encrypted: i=1; AL+hErGgxvN9HVHRM2uCQLjGd8mV7WyznKHQCL9M+CKQztKIIL0ndJosAtri2wGJELggL4H35b/6tpBZZxFO7rezzHgI@vger.kernel.org
X-Gm-Message-State: AB4q+uE7C2I1P0MdYDH3q33K+ZaRJf8rgPemtYqAr57+VamYEMnwYurm
	3oZYH7r1gM82CBsuIhsnHhT25It078LcKwOqHOrc/Ubf835GvgZpLuMf
X-Gm-Gg: AZFdTZcHxxfnzGp9u4J/NzuWKjiEzu3fGJpkz8yPDh3H7qbt/2SPGNtnv0CqzvpIoWQ
	Z9RdeVeTXxOaOA8YnzWhlEwc+pqMS0JKjq3+lWG7FQ8kBW2xPawITtKEXczuk/2ZzZejoEzT1Kb
	Xtz170kAMBuD3sQ0y2Jj/rHniIwThD7vPFtN0FOPq6tXU2cXhmiHURbp0fwLNeMwzg1vkZheBXL
	VMDUcW50HG5xCplLicaVkQJw4bDrUQW1DWir/mMSyLwy66QvGyY87ozzSlw2mft0W1cq7m6K1R/
	4aG4qT5OyNfjzHB4MXd/Q8emlmps6rhTxLYMxKEe/o4PkREtn8l9CMPfKG7BZRxcRAmXDjjqAAp
	Mu7fwgzP+jt5xq68lGMPQfL7jifRiHb1kptjGJPDhClxV6BcRaY1y/7DnSDPwAWdONUuXLXKyyw
	nxKsQlv7UfBcDPZhaiKcTzj0oFIzuZRw78T+Erw3g9Yy+7McR6jO1ff0fbeyqf/MLzREpV3MCGt
	uyHcY/qMPA6ve3SeycnuXeJNGCbL62W03ImtORxj5grnbUzM3P0JbslDGAW2YpfbwdOWjVM0Wxc
	HmBqV1KhK+NglHVpZLOcNsXWYxe4CXBJPlRaLVgUXnHwqTgN0HgP54OyuW25rw1TaIB+f0Y++9I
	4+V/+6+kAcGPlL+y89qYxO856VwTtkLuB4sq1Lg==
X-Received: by 2002:a05:6000:420a:b0:4f1:580e:4506 with SMTP id ffacd0b85a97d-4f1580e487fmr9185799f8f.20.1798367953548;
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm30930325f8f.55.2026.12.27.02.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Message-ID: <d34d0fa81a6214de8351ca947982111280a04d99.camel@gmail.com>
Subject: Re: [PATCH] remoteproc: qcom: Report a running remoteproc to new
 SSR notifiers
From: Vladlen Grachev <webholt@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, Bjorn
 Andersson <andersson@kernel.org>, Mathieu Poirier
 <mathieu.poirier@linaro.org>, Srinivas Kandagatla	 <srini@kernel.org>
Date: Sun, 27 Dec 2026 10:39:12 +0000
In-Reply-To: <sashiko-outbox-289246@kernel.org>
References: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
	 <sashiko-outbox-289246@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> [Severity: High]
> Can replaying QCOM_SSR_AFTER_POWERUP here cause qcom-ngd-ctrl to
enable the
> SLIMbus controller twice on PDR-enabled platforms?

I don't think so, but please correct me if I'm missing something.

As far as I can see, qcom_slim_ngd_up_worker() waits for ctrl->qmi_up
before it enables anything. This completion is signalled once when the
SLIMbus QMI service shows up, and reset when it goes away. So if the
work runs twice, the first run enables the controller, and the second
one just times out with "QMI wait timeout" and returns.

Also, if I read the code right, the driver can already get both events
today without this patch: when it probes before the ADSP starts, it
gets
QCOM_SSR_AFTER_POWERUP from SSR and SERVREG_SERVICE_STATE_UP from PDR.

I only have an MSM8996 device, which has no PDR for audio, so I could
not check this on SDM845.

> [Severity: Low]
> Does info->running stay true if the remoteproc crashes with
> rproc->recovery_disabled set?

Yes, it does. But in that case the notifiers that are already
registered don't get QCOM_SSR_BEFORE_SHUTDOWN either, so a new notifier
just sees the same state as the others. running is cleared once the
crashed remoteproc is stopped. I'm not sure it's worth handling
separately, but I can look into it if needed.
