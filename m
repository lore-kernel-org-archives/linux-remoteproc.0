Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945848;
	b=hKk9G6vSZY0v2myqS3lPX1N5wnMWEY4Wb9lgY+7CtssrIVWTZ3N8z0vtyUOT+WHBOym3
	 hUA8tR4VdvLbI0tyR2h8HOZ4SrLE4S47hp0spMs7c8qzLxumkdU4K5dL04hXHs4qHG2nR
	 f7gOsTWTBBvnEUldOagrNY9eFAUZoF4qNoPjm6E/Bi3Buz/JuUqHo2wVXwcHuKKcSTw9U
	 WwxQuFE9F9Y6fC+uC3y38mRi8uMxEfW2HGi/xgr9JUFK1jEfp+NcYVAKLXR847e2XXa2M
	 fWR4vDRJU/ybgsQ8od/lEhb/cVbz4vb12Ha3QCFzwvB12oUETsfNUsBr1bzS/ve/yuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945848;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=2dKwJo0HztlvkihTqxv5ysjhvmCipK58Ly5qLMA8uVQ=;
	b=NLyrvHqAW9gG+2rbk4yg+l2J5OmssxhngovrJelMIJNalkHYHLc3QqSN3gDb5vae2VCg
	 y+8hecxdBjM6X99hoeSjdzs7/Z3LrjaAH7L1aILseQQW1O4+LXly6VHdGUnWAZjIiOwPs
	 fOy/X62NgouLZwNZT5rpgxqU5LH3IwLpfdPHxBntskQWMOv2ZoL1A50cwbga4v7fIlGHC
	 Qd3VjcB3R4R2UDSJu8gQlZoJe9HfkwJfvFgo7LOUFg7alf+/dqCA8MP2rkApcryoe4gud
	 x1gby6Heen7HGKk0C3TDGHFsqRek3Aiijm+abJCzF8oATnXcgOPMMFHCE1G6vhQqxEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=PJxanyn4;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1754606A33A
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 13:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1754606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=PJxanyn4
DKIM2-Signature:  i=1; m=1; t=1797945845;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXJlbW90ZXByb2NAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:ZtEKYq8DkowLmDPT6uSTcCmXUYma
   YbIq5F/EnG0t1qvI8N+iueoWOexE8CcuFOTp/FZlMuXfwwZcPimayYHtcDuGKZ7EQ72xxltLxu+
   4pw+RoQni+/s9j7mEDMfuIK16DOzwFYo42x9zVY5Zha8VewT87tId/e7Qadl05G1NqFXreaOIsy
   6oiJ02GKrOQj2sHBGP20SGQ8tvAYVIha69EkXK7UheXSAWy3sMMElnI9+YJuoIcmgmwEh6IBzdn
   LKxi6cR09YcVPOCZu+HZII3YYHcSMfZF2GLtUsQmqltpnA0N2STBtkPuZkwTs3vr5rf7RnmcwlO
   6tr0xVLNDt+Ytg==;
Message-Instance:  m=1;
 h=sha256:
   lrpVU17j01uswU392KiJI6MnVwznlzndsXf+aBAs1Vs=:
   JVBud5UWQin/Bi39QGViO1KDTsQVNR6PIJWSkA9hPzc=,
  sha512:
   Em5+lXo/Wyw6EAH6SQzSIFzdj8eDXRd85znq/4eiwLOQA8rhwzgeXFWc5Tm/AZDnDAv99nTQrNEvSBHu/RvuPg==:
   pVZj5rMUCDyhyxd8NxWeIhSi3fPhi+TEsgbRX5sHYMaV0ixRIZ3Fqx0INLTzzeopw5vB9j9O0F5WW5/NCrI+Nw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797945835; x=1798550635; i=markus.elfring@web.de;
	bh=2dKwJo0HztlvkihTqxv5ysjhvmCipK58Ly5qLMA8uVQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=PJxanyn4YRMlGbcz3fRpoy2eFbXYDu+16wN2MBdySs9EGB1WsWEOoz84R7nFiAY0
	 Qa56QJThSUHEwQUSDeS16buP++IyOhjchH8wVvyV7R7ykgl01sSSWWN740VOnBNAi
	 irj44/+4SOqkg1zi8wtzOZjWcwIUshMf08ER/hmVCBnS2UXljM0+EtdKcGtNQHH+M
	 Yqm7lf0uH62dRO0m0cniOBhtRW9Cs3cgreyY+r0hSVJSnzc4XJpBfLkZge9EXAKfp
	 TOPaZJxiXkB9Jv3Gr/ma+VcuAzd3T9lZT3+eTZvTLLePT03JsEGd+5bfNpb1Z6A6n
	 XozZaEhAZxNVqT0h2g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mq182-1yAKe83uza-00loTk; Tue, 22
 Dec 2026 14:23:55 +0100
Message-ID: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
Date: Tue, 22 Dec 2026 14:23:51 +0100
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 netdev@vger.kernel.org, dmaengine@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, Andy Gross <agross@codeaurora.org>,
 Bjorn Andersson <andersson@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Johannes Berg <johannes@sipsolutions.net>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, Paolo Abeni
 <pabeni@redhat.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge
 removal
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Z9J7uRpmDNhaG54njaXCFshxyDgPVUQUOYTBgMLsbfrqkbt6jix
 Vb2hP5XuXH9GbHBZXNE/77SMci2czcrxgwvveU5qC8/g1mPSUEtJ/Izfc+QfAc0JKAaAxZC
 tMKpPciJol67D+L9+slBSxt3ARBZJjEqeHz26dbuFhhUQ5pUyEgvZYDv2iJ9Rnh6kJ/rMnJ
 yf0i9uFTRChLRQ5Yl3x7A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:oFFF361kwTA=;CkjYP7cY0EyQcErRApcfLQ/Vng1
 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
 qQI=

=E2=80=A6
> +++ b/drivers/rpmsg/qcom_smd.c
> @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device =
*dev, void *data)
>   */
>  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
>  {
=E2=80=A6
> +	list_for_each_entry(channel, &edge->channels, list) {
> +		spin_lock_irqsave(&channel->tx_lock, flags);
> +		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> +		spin_unlock_irqrestore(&channel->tx_lock, flags);
> +		wake_up_interruptible_all(&channel->fblockread_event);
> +	}
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
