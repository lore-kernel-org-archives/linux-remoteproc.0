Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975177;
	b=0qq5mcFlBPIrxriRggqMVQ1YBNKWH9abFvE08qteuE/5mpa/oevyWke+wJ+1jrab09uf
	 DnY95L5/a6cVDwgaqhvpk1qvvFjvily334gWY28qIjBIO1GgyzAokwyUIpuM1aqRgAYLf
	 6WnK3r6om0nHOtzQm2hfThK0l3q8qG5vPLcQyO/tZHW8GpzqlAuAcsLovsY8mT3NkRro3
	 4z/m+AtlgXQ0CqETKVCg+ykhYiEZk/jfqDihp/SihJrpeH1y7p6+mXt6Xbcg/UqWjIdPJ
	 Ztdu2TEzjKC1bxmqbuqXXyvcyaX3zqDSfK8/LZlO8SYwq9qJzLm/Xwon/cOSjCXpDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
	b=daSKvQ4STUPltzbdttdEflCcEZfvudjKTWNAsUcz2/8qXDLyOe0MlSpS9bMUesqEAs3f
	 T3rs2GVA6UoHcbtGtxCzbejTH7HVPyloeLTnG13kRQdEtsEhTiTu/dBSv5Q1Zy/EGFsAl
	 iSZrlmt/O92EwaTCp2hKpy3xKUww05fgtVN78PxiorL90ABdGocEP9jeSD7c2onlXDFak
	 GYT5kMLmVv2d4qyy86kJ1q/2w9Xa7AG0AcTyXSMc4GXqMpTu6WirddjqlekDXFpAxKmLZ
	 lMzUwfuCNfYsbGTTag7YVp54oLZ/UxGlTvafTuk2xcNpWOLr1e7Vmbh/JYSgj3ON0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2792E606A329
	for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2792E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51bf011392so503973666b.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795975175; x=1796579975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=aqfN4MpRjjkJAuH3Wty7kJyCzt9stqy3WTBxcvHOvQMCN7rVvb/MKDe85qEopDm/HS
         DPFFw9VbmWT6lTQKKs1UV+VLTk4oGwzxHo6Uf0nR976eLUJ9STTBYKCEbwIDqBN11OPI
         Wen4APDkCzJhOQe2DVU9NdfNetYWsdb+R442iXzdUFi4nRZHhs5wS1JJ8vK9jFBXxL1B
         4g0PH4wWhoZ/QdMbY+/jOvNw6a6NVw6ZWjJedLrZZwLfqdjwJbkNn3XNO/JgyMYY3qlg
         zTwPzOJtraNmzYIhSZrZi5vfs4j+SIJMxjnU68OsZ8Q+9q5vFbMg4nZUHIFjmSrv/t8b
         wwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975175; x=1796579975;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=p2SKu98yK4a3D6gKZH3m6E1yEX/OoKx8vOZup7qVX4kuyTMJmpZRQGPietW/9UHYW6
         psZB86di9YZpeT+mRUJhp05Bq4EFrzUo6mAZn/Tbtg1WFmWjOHrz607ts7x9ic+MI07y
         qKJstPy0BLIQ2oRIVqRjfeiBJUfKJQpj1iDAErhk8uXd3CYS7wytYGAICcl7lvKrKqsA
         B8kns1IARCbTZ41u4OlbDwvJPUjTEhy74uUKkF0JkczmTa6q7wocZbTlM36Hp8R513+m
         ThYYDbuPXGBchedmfa/iEKar0IdBBmKADAN3fh9SUfP4wnalY+9UYi+RdArgn1NhygoJ
         CPWw==
X-Forwarded-Encrypted: i=1; AL+hErFaEALa0f6koCG5Zd7SCpBfKLBgWEghcc6dxwF4KGZFUB/2cWfcVMZeG6jb1JhaiG5yLiHWTGFE8woFgicUeYUs@vger.kernel.org
X-Gm-Message-State: APuU4Z+l5ldD9BpPrsBTwHZQVhhe3bayjyaqWkJez5L53H6I6i5lPp/Y
	bYpPzv+v6tn99ClKDZE56RTEnqFM332KDjttiilFxYi1x7G/cZ1OWN8qpAu3x6kWXw==
X-Gm-Gg: AZFdTZe5I7h/UqVp+8cNz65ETsI3RqeLnJxstChLQ6Yf3xmRnCAYcsx2IJqkSJQDoAN
	Fbf62UdO+rE3kTawlcohMUwKUd1CupJguyXt3ywbvgmKzU1rTEb0AU1wXL07Xkz00c9zXBnZERI
	rY2EZQ2o3yrawbKq7ldhPKaJ2OQhh2VLER/M9iTWVhIjVc8poh1lukE9PZHdY+58M+oi+0JIteC
	V/YPrS1qJ0WSlSOcslD4Ik9YqRAtyn3qJnXOi5xojYgIsfuuVORKDJ29yeTC7IRDXq2C7d1YECf
	wU2u61ffAJIViCtyBltTnXONViF7mhCUz95VbhUCN5wMcAaCNJKrcaNbwgqgruiNQuXYx1phFBp
	JGBnnlF+T99mUmMuIayL3daaNbzQjHPPXkD2Yd8kbiRQFaX8Fq6gDxlYra52/vsx4ioAqOyhETC
	STRaadoMNrppyECKxhFEL7W2o7UuhxAigWduR2uSHra/EVlHvk+IB113pG7nKK5nMjO1u1FANiI
	KKi2Uw6jRiCNBvumqFeavR1l9HOn2rN6S5PIfGv/pxP+QfbJgaMEAFwnT8x7e7LOjiwEgVEnXpk
	atLPaZYVNCFAqNNIwOfZJLBf4nDxW8Ga1W+6tF6PX5HS08fOoxTjL9+uTjI/BOG3ZjEgwvh4eBA
	eW3RTETzrwggWnIbgI6cx8bOYueoQmAkOry52KYzFrJOFql8MWx4PjmmQGQmOItRn6YreBLLRI2
	l0HCu0NsHOcADGQK3JsEiO2v2GwpFH8aRFXNIi6WmDc4a1HFLpBSKluC/XmGfThm+qU3qzMYyPD
	tTHZCpqsQJCUvLyoOg7cO6geIWfqEEyX4ozsNj97nhH59Xrlr0bxrWUC0ubBfk7CbOYDJTOi6zl
	3g3NrC1W9l5OBM9eZ3UQznJQ+kT5cOauWQ==
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1791537566b.47.1795975175400;
        Sun, 29 Nov 2026 09:59:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc1b40sm1074624966b.54.2026.11.29.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:59:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Sun, 29 Nov 2026 18:59:33 +0100
Message-ID: <20261129175933.2554643-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +#define Q6_WAIT_TIMEOUT			(5 * HZ)
[ ... ]
> +	ret = qcom_q6v5_wait_for_start(&wcss->q6, msecs_to_jiffies(Q6_WAIT_TIMEOUT));

Q6_WAIT_TIMEOUT is already in jiffies, and qcom_q6v5_wait_for_start()
hands its argument to wait_for_completion_timeout() as jiffies. Through
msecs_to_jiffies() the wait becomes 5 * HZ milliseconds: 5 s only with
HZ=1000, 0.5 s with HZ=100. qcom_q6v5_wcss.c passes 5 * HZ directly:

	ret = qcom_q6v5_wait_for_start(&wcss->q6v5, 5 * HZ);

so this one can drop the conversion:

	ret = qcom_q6v5_wait_for_start(&wcss->q6, Q6_WAIT_TIMEOUT);

Julius
