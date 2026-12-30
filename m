Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666936;
	b=HSHwNti8izqsMjy6Xj8q0lsUx5stN/Ifdy8P05I+KSy0JxzzjM7oXZjLwQNSZsq0OP9C
	 Ud3K7YXdzqVb4eBPHht2cBhqPJV8/1yM76yfpyDLagklqkMRKoCjfuSMthZ11iDKIC08t
	 /VisctkptCARHcOPh0gBIfa1I6vBICwUr4pZpsXJMBJdfwm5lCvl9cE2DGT0CkjzB7Hz1
	 W66vqa3WEYBbih1gsc6FZXfjaXcqYRYxLkmTLU3+HmygQ7faORst7Bs7jnjK2z0TRgkqc
	 Ya77rhEARKuii69ul3H+mrvdKDAT4XQV1MwAjgpdycHTB1uddiQlM70T/u31PwWAtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
	b=eoiFtFMN7EyN0Mo0yWx/sBCNHCdULyaBBueyuxxVV7fg2J5tby9fiNGmr6cHVr6ptxiQ
	 KNXTZ4RuighHy8n/Gda/SNkISwiX7HcufF4daO4KEuQwtBSKefrIC7NTxfG/FzFB/uqWe
	 jCivWlswORj7NQKKzpw84cDIg/riA7JWPyfTKtWXe++dVMzVSGzYqZbrhlaNmeU5XMTgj
	 bPcSj9ZC+w4St0y4E0KWJKWjdA16aYo8MZEcx/peVW3pxlN84BJKTjCUc8rFKqKt5xdB+
	 il570lWTSGvwFWd3pa92582UwuLmRTLmXZza7rkFYeJnSobzOJX4ghQ6qK9p5vKk4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B7E606A684
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 21:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B7E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUrDXsYj
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92489d5040fso64364276d6.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 13:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666935; x=1799271735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=nUrDXsYjM+qLDRx2qZJlEFQlI6MH8+72tHrgcb0NO+TqZ3IAwTvFdp0jdjyqTclH2h
         M4e1TghrD2SXZmMd0EmntStejzz29/ggvpoD4rncd9pMdZafs1999valerJAcSt7bCx/
         7kSXCiW96LglLt7d/Xw9bRul+J7DoSZJxwp4VCJ4HTgeDngGtAtiTuI8Keqk7ZlgBj2h
         iEw2qdD+9EZcK1lY4uQZ2rmlKZXOXwbpnFDStlbrRQ4xSGs8awnxKBANQtGxTIP5iVDU
         W1M8QvrqgiqvbXPQZtGLpW/4TYso+7AHeRDG6cSJ2M7bCvVOQU4HCY0o4t+j7TNBL9Fa
         IwDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666935; x=1799271735;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CK8TJbxK0SRCNtjgyKOf3lsbRzxXQuZT0/MUkYr4514=;
        b=OEKDAP+qe63M0ddOEUFMrAhcT7wZ/Z0GS+SMI3PrbpCy7YhnKaxzDn6oslYyOmjyGe
         CWnpQ6NPwvt6+wNGL2HLGBSHRyzHzT5KpWyoFxRwurFTzU3zDRd3BCFmGRcZ/GF5MrrI
         bCum041lMZHqUavDx/1Sx8QYWOZHc4XQn3OLBMb0Cw0AikN1e2zo9iJI24OcoJ3wBrS7
         hrBn+jRTZ9zEFxX4Z6iFuOZEJpUdRcsoRukUJfrtClpFeT8/hu3P43MsFKTekEvx6zYj
         xRs3ZCkYt+tzuJB6s4ZP5H1D4Wxc9B4+QkozZBr1Sdy59dJ/w/tkipM2xbfaSViXNFzF
         cA9Q==
X-Forwarded-Encrypted: i=1; AL+hErH1aYd6xJGpMZI+XTDqN0ql4fKWtt++UTXD+40Y+Uv4XUnAQMxq6QjPg/YazkeprI7+VUn8Q3qPbt53Kl29kHCY@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+dROMi8IJsIE8c6L4hVjY2jU1aJ1mCA8oH7Gl9qYjeD0J7dm
	kPuZwPG9Rjmiab+2urH0ksBF9HH5yZPxsSqnhmAyLO1FD/DLWDOej/37
X-Gm-Gg: AZFdTZfjoGab8Ox+TPVexN3qXroGcmEtuxJVX34RkLgUvjes89iHeLGolWu9KTIjXug
	f8rGLOvD4QA+HOGJCIJBY8ZMNUMdxYPfKn7JCk4lbSlSUxL92VLOoe1uKePipRf01I0Pqb5piKi
	4/P9OV97gQ6/JGXpH892pQXn+jxQoBBsL5uDnR4xIUdAmOXFeGqDf8zp9TI0hvcBV1Bhq0mQbjY
	uWMaWjcAOyAXBwp4Utk0E2HM0FHsY8TGGy/br0PAq7PBWmlEkHvYAXD4fV5mWWmOlUKYMzPJqlM
	WfFGlFpZD8ITvF+qWzeUYERwCp5qh/Z2jqQwmpz+n94VmCHQjXsP+OiN4xoVyGIjpauRMIns/8a
	+Uf3joS3kMKP9E04xVYYGTItEaQB97BqgvpcQs+vpr6GCU2Fc3EUfyjWj9LFzgIEPJrtvuNxZOy
	mAZ4efDI8Twt0KOygNKk9rQlVDBv+VJBR02tsO1pdnTIQu99+Xcm/Or9Qq9GQs5YOwxEUPZcWJw
	p4YBMhlsbzGkkHxBWn3xOTYvH3k3QY9gH0sp/6zNqi1tC7XR992o9wQNn831DOWC+3RZKrjvG9D
	Zflws14zIbesoKR2E9Pr4CK5HM87npxFiChsNgtDJGqJFIphUCsuCjLRF2D42zj7y2YBiapUa28
	5Jeb+nKSnvsTt4v+ehYAAAD4ejsJa3sK7o03JRsPLF+b/KCoE+mWow/xyjDIoZWxRtbWV/0DciF
	qML6NSuA/908KxqMF0z64JUgMkvHa72EX4yJhiSI3lc8xWwzGsy8gOFg==
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr520833436d6.12.1798666934708;
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92685826534sm82692796d6.36.2026.12.30.13.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 13:42:14 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <dfad45d1-32be-49da-b7b5-1148a8f59971@gmail.com>
Date: Wed, 30 Dec 2026 16:41:42 -0500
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
 <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Language: en-US
In-Reply-To: <15fc574c-88a6-4c92-8cb2-d0af74887d93@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

A follow-up on my S5 boot freeze, with longer runs. Both kernels are
still 7.3.10 with my other local changes for this phone, and neither has
my send fix.

Restarts that came back:

  only your RPM message RAM patch:         500 of 500
  that patch, your series and my bounce
  buffer patch:                            325 of 325

There were no freezes and no RPM timeouts. The second run was meant to
reach 500 too, but the battery ran low.

An earlier run with only the RPM message RAM patch stopped after 36
restarts, when the phone hung once while shutting down. It reset by
itself and there was nothing in the log. It looks different from the
boot freeze, and I don't know the cause.

So your RPM message RAM patch seems to fix my boot freeze on its own, and
I will probably not need to post my send fix. I also saw no problem with
your series on the RPM channel. Thanks for pointing me to that patch!

Best regards,
Olivier
