Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501483;
	b=brbIMUNqH58d0wU7APbGnBFpBmL+k7dpPmPtJQKD0XVKRYWxJhIjIXFxqOtJRyOoYw6w
	 9fhGdIgVmz8oIbA8ER26uXewqWaYOoVh+QfXUW+Cp9cVb5RjppJ8MdC6PqwRoVkXImuc9
	 lcHeHJEjIzQyJsNYeJoikniWBPKAop6a3gGo4Xy/sSyXz3F1AugVEB3WfkAHb5JMOw9cc
	 mW4vJ7I8B0fuKXtxUFhPMn/i9lCIIW/msegd+xWTaapJlBhD0ibvPoSK1gcosTgf+9U29
	 +3rl/AnTLV9T5vk2B/c6l8traL7vNO7bPpAsXRxmnlIvtTCVeXmIyQ0tcJPo7W5Kx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
	b=VclSfZpvhgx8ZlFO8jWA1v/rYR39LrpX1CPbmES2PDvGyCBuzA3+3HMPhV+Q/ZK1U18m
	 fzH54n8v/luRchbhAoHIwdIDPlKESUf7j36YleD35QcprB/pjHFWv5mCJRLHABET/4Hlw
	 Q0AbmcQybZFWRwXpIVwkXFZxqcH7dh5ow9ohVPfTOyEsit80bPzyLHbJOSGPckAgpaf8J
	 MF9y5TRZVGAtVtWxNd815cKPksBSS0TvmepjORD9/YTELT91CJNI8dMalIwQ/lEHECnZX
	 VoUsgRBhRrLi0/Mqsr+NoKW50TsHFwFjX5wkqEXbUmsxKyo+JYi1kbF07kXIVnBSSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYWDwo+m;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1496606A32C
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 09:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1496606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYWDwo+m
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso426406e87.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501481; x=1798106281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
        b=JYWDwo+mKTCb9dlhzTKLD2ihf+O4lu3KPvG6YiBKdrqVviQoUgKbZ4Zq/2M4Y9qb+x
         zudbO217FOshoepcyWIxN7UEJKeivIraxFrbMugp+dP/aaaKJ6HUWSRj7ZC9BZ7CZaXv
         OMBhwqAUsICfB7m6+gUaWGk9V6EK6akuFHDQ870dFw1LHBciy2lQRj9X/Zt+lsCzje7N
         DnkDlhSI1v4EeUasNNOSTSV/je4rSjjyQL06iRQ40EUMU/ogHEZ1E/bjiad8ZX7eEJLu
         FNPfXp3HbUwAC3kMcxqmHwW4bUyW1mHiQhL+qNQtHqfKMZK+TiaBr1EuSYjNDCNNeyaY
         06Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501481; x=1798106281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
        b=uBDVJX4m/VRpBNaNrx2e6RWMzqTYoZOrc3Cg22gPWP9Nm5771DsgyE2XvsWeXup9v6
         1PekXbQeTgK4dNj9Ilxdy3waFqm5eRKnKzBKcJvy2tkt9g0p8zESUlTP/eECFwcJzIQ5
         /ebp5ygvDipgppXUvZWwv0fivKBBIWeaHyDp2dWQ5/qANJjI/YomnrMuy3UUIC9o+IlI
         xc8E3oe1+5eyhMtWsyxRVqp16fMXTXGUKyTUbdprXLZGEjrK1B6MqOMpzAaTNGF8bU/5
         kYany75qXPo+oIuHNYKFH/OyyfLNsVMuaj9rwBvLcTFPIwEpBNSJNR4hLDpAnXIApHjm
         j6vw==
X-Gm-Message-State: AB4q+uEY/I8YwhUxoWKOkcyyXxsumvCwo64SlFxXyDzXRFf3tXxLq/r5
	jdU3K+wTU7fT36uN2d/a04AP53SSxPg1+v5z/nvVMuMy6XFA4ChfqtPvQ8qZZvMe
X-Gm-Gg: AZFdTZdULwyVl4tCGhrWAqTQe5biY9HuTr26IB8Nb5mnrJ/bjjUKXuCpIDrvWd7pqJO
	KLfNEh3AVwj21GKZmle0cdFNLaGih+EzrdECWzb3Ybd0wXxr+0QAgy8P39vJZFbNfdtb5I9teWP
	YSWHth6z4vnC4dDCbTu4fhdsp+8l5yipHmQF8iQUtF8PmgWGdbf+PRaO8/rqCH6Enuwj0y2a9uo
	9w5vuMVzF7+owQeBcXh1ugnMc2vVSyNWvM5TTmeVe7LvlIGb5OM38DyEWJyKgGR2RDT9cYlD6Kw
	e8fqsEoKaSuQi06IjuvryH+dfJN2OU9NjJkmGeBgFbJqycQ45N7RO/gJbcTPB7YgynU4ZKURhGO
	XUeMkANLiW5p/pPbhu/KVdIJI22eIRpbJIC959b3UHyme4eh3Nt7AwCxUSDvIT13n32cwyceVnK
	WrL6hvwdrgEv8B9dDga/Sy0mpyh5DLwRQylvPl5NbOF83N1SSnaHj6Km4VISufo+oakoE7mSUmJ
	BXnWAPrCv3ml9yp4FWMV2AZnZc6MxSP4khH/xCaPrt8eoXxlT9DqxY500h9b7X+ItHNJ6YCMbXh
	AnRAmtCCdMxTJnHifv8gtEFQLQR+B8mMATKw10O54Nzp9K8mLtCOI2yHlnonNt65swzDQ8/Xhn6
	pFw0BiLXogCqn2DPzJEKAkoSRCekuckOyIj5zw7wYutytduelsKZHAY7/5q35LJFQnW5bCSCAEO
	CXt+gs60euyrOddRkMiHa/p85Lsq0FFOGDxAxd6Zcuacm3sgjtyyN5
X-Received: by 2002:a05:6512:6192:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c55b02da5dmr349926e87.56.1797501480702;
        Thu, 17 Dec 2026 01:58:00 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272337sm1679606e87.12.2026.12.17.01.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:57:59 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu, 17 Dec 2026 11:57:49 +0200
Message-ID: <20261217095749.930954-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203170512.3597156-1-gabin278@gmail.com>
References: <20261203170512.3597156-1-gabin278@gmail.com>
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

Gentle ping. The qrtr-smd patch for the same problem was applied to
net-next today:
https://lore.kernel.org/r/d3c4d1ef-e142-4e49-94c4-58f9faf7f63e@redhat.com/

This patch closes the other window, where GLINK drops the packet before
the endpoint callback is set.
