Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518790;
	b=tl4bF0BFdBzxtFZFAuzd3QFYqo5uox7Hj7QVwVuh0S3qu7lL3KDRF/e34p6TvVDlyUkL
	 glG//uzk6NtPtaD0mATVLOli/5BNYcivp3qUqIlLWPhzmivc99vVGRMps8nhBlsiJ53+A
	 3T3oOFbAX+TqIuLyW1dSRSJqXY31kpgstj8jEr9lcOUMqzIAGjOzmnNmOrHthQJSPZOik
	 07ET8pyeZ9gPwKoW2zyp38hN/MLAMF6pf+B04Vu5uw6aw8yZvJ9ElMcfZ1rZf76gRTbBr
	 SHWz0bcchvIP0crqMnQ04chQcFhCWKBdoZ0V2H/TiFW5I4VC9LK2LAMBAasrI02icUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
	b=1AGb/C+sxDPtTy2IFCCZYKjzCdXkC6Vp43ErA/W4bB+qWmKEYO3ScGWu2PdIFKihVLQm
	 JZbFJbCzh+k+I5bVgkNDphxUF1Rnpu4wYZc1JF0mBqWCm/0MOzZv0d/kesvt0u0/iLdWX
	 Dyp0IIiOQi3KjJc5oJfbrHghiCW9XIz6HirDlSZ4psCSJdjH60rmlo+BuiRDeF0hN1Rxt
	 5P3QZw0PD6J84tjUZ3HiMq8/7WDGOQq/4eflrt1RUK8rHCu8lmmMciiYvqzarFwmiuQYH
	 BymPPqsKGL0BfP+0TnBYXa/13CLDC+2363fpM3Ms33LbCHre7tjoR9fNXxAD6J4rMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9jLn6NO;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F721606A323
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 14:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F721606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9jLn6NO
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso733383e87.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 06:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518789; x=1798123589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
        b=Y9jLn6NOX0KO97qIDqReQDetSNlDfgG4ijVFxPJQrLirPZpgUxeRS5fD0HMAwF84YI
         p50tTkBF6IrvfWDQnzivaTHHoOuR+1eUzyouvqkdux3ExeX87F3hadgkDzQJklAP0IMQ
         nV/yAgC0p8NXwQaBLX6Dw/ZerQ1GcwJwDZ2GteQJAKY9sOpm95twxeNh9g1KCqO50g/E
         6d3RmJ1ULuIotiXgtpaXjyHEhSFvW08bMHFzxxstr5UOxjF8++6xaDr++WpFm0zFYI+9
         laaGtEpnYU7ZuxUgUOoX53rTU3gPKJh/BEDrfsGkXjqZIfqOfDvxAWLizhsbw6QMu8Q/
         SvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518789; x=1798123589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zq7MPTnd6aXGG80JEKcB7yhfQkSzKNi5iVqG/gDNLi4=;
        b=E9vsUMihKLVQx6h9/Hs6VZfcJmSVMwmgDA1zXlUrX1pCRzFtZ1+NCytZbqsgil0PRt
         r8n2tdmuyST4+p/pMkNW5B3iMfI+jGJv/HI6R26FhxYTNMS/No5G1sRKVHeNbXjwqdN0
         z+4zAYid9WzunvV+k0rbCTmamlHxmrNffTUcfgoyykJk9F5AgESIwuRSus1HS2sSlu8U
         FNNwWIIRk4AvtUf8XZ/fmAsKg3rYpgMxH7QcaZK2YfBHuncMBzDDnr/9oxj4/1E+jLLK
         JdW4mx9hSokYLvGGjTNr3Hfh7FiU/hse7I17WOpNhWYYklvx3aqI6fN+yMTV1sJH1sO7
         p3dw==
X-Forwarded-Encrypted: i=1; AL+hErEqYtCCub8QZl8vp1dCs0OD8FXXec+64KKmhyZm6EiiDVP5a7ZS8FSghN1e/jfOO2on+ayeimD9/pNkKkt3A3ms@vger.kernel.org
X-Gm-Message-State: AB4q+uHNGtDkzU4DpGct39bxpx5JsaWiwo3Fw84/b948HEipKWTXVeve
	gVsfN4EN21C45/uJNwPtAZiJhVcBqOsu4aPG1dKEiz0KfyeJFEbfor0csg7fsoZl
X-Gm-Gg: AZFdTZeb4v+JvGD2O3CcCynvRnDnffn2x0v8buTNPZbG5LPJ390f0Mk0VecZe9p8LOo
	ZlpEgpFNbQeC1ZrvrdAreMveFRN4uZJSeHfOD1h59lWF0r6r5mS6w91uR2fwnyrD6HyeYTtEse9
	U39YllMIZtXxh+ABgZ7s72EHNJ9fQLmCzJ0YBoaq3GKTqAJYQ9qcv5AqO1DFGFnfI26ntpH+z6A
	IwWrLvgDhj4FEGGrRvpOLFA5EtIXt5RsVRjy2hjVmvqKz93doMpxqJSOtevmyl72ohcKKjje06y
	n69AIygFxlRGvbXfD0fOfLsJY5zRs0hnss0TdoDZegvkZ8AVS+3tYLBSw6TbwHUAUKSjs5WIpYm
	jveorBY4O7j7BTg/ZwfuEohuPnOT2cqu/Vyr4WDIz++iM6qYU9hvWKa8QR34Kwi70pkGttZHNkr
	9mVoI9WIFqOMxMFLsJh1DVQJZfuRVjLz34/NQHdYhFVcRM1xtoVlrq0llWA78va0XPKecE0Xvp5
	1gY8qX92Ix+BdAZUywFHb2QXaS1ipzdDhQdIHMv/owZU2HEx90ztykh50Imz7vnM/qJaZikDCkX
	qu8xKLfzqsK/iPTx0awJT5E3zHXQBNGv9xn4vp9QJfNwAhXHJeRpyGXlYnu3mPXMNvdmoFzhf2q
	Qct+9Q+Xhct2M2cm5tx/B94wGDhQPIEyx8sIdqa0NWnZV62QfiTU1fJPmN6PByfIYMGxcJN6H25
	QaIbCvbNYtJbsxG3rgkhSA7oN0tXMOw5GEn7fOqpjSP483Zpr4a0nI8fV0a/M/lU6AxJ0manWIL
	w==
X-Received: by 2002:a05:6512:6d0:b0:5c3:a1c5:cec3 with SMTP id 2adb3069b0e04-5c55af0a729mr650401e87.10.1797518788280;
        Thu, 17 Dec 2026 06:46:28 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c557fc4314sm452408e87.65.2026.12.17.06.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:46:28 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu, 17 Dec 2026 16:46:17 +0200
Message-ID: <20261217144617.1404992-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayO75NMQaQHwvegB@linaro.org>
References: <20261203170512.3597156-1-gabin278@gmail.com> <ayO75NMQaQHwvegB@linaro.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Stephan,

thanks for looking at it.

The first point of the review at sashiko.dev is already covered by
e4a3ce840f78 ("rpmsg: char: Drop messages that arrive while the device
is closed"): rpmsg_char drops anything that arrives before the open has
finished, so nothing is queued.

The second point is right. When opening fails, v1 clears only the
callback. If a driver without .callback opened the endpoint after its
probe, removing that driver then sends a second CLOSE. I saw this with
rpmsg_ctrl on a modem channel, with the open made to fail in a test
build. v2 clears the whole endpoint, and no second CLOSE is sent:

https://lore.kernel.org/r/20261217144223.1402454-1-gabin278@gmail.com/

On the missing services: with your qrtr-smd fix and without this patch,
1 of 5 boots with an RT task slowing down probe still lost the modem's
HELLO in GLINK.
